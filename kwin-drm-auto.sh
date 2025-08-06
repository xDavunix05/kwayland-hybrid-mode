#! /bin/sh

hdmi_screen_status=$(cat /sys/class/drm/card1-HDMI-A-2/status) #check the `/sys/class/drm/card1`(adjust HDMI port) 
edp_screen_status=$(cat /sys/class/drm/card0-eDP-1/status) # check the '/sys/class/drm/card0'(adjust EDP port) 

case "$hdmi_screen_status" in
    "connected")
    	#if hdmi is connected use primary dgpu 
        export KWIN_DRM_DEVICES="/dev/dri/by-path/pci-0000\:01\:00.0-card:/dev/dri/by-path/pci-0000\:00\:02.0-card" 
        ;;
    "disconnected")
        case "$edp_screen_status" in
            "connected")
        #if edp is connected use primary igpu
                export KWIN_DRM_DEVICES="/dev/dri/by-path/pci-0000\:00\:02.0-card:/dev/dri/by-path/pci-0000\:01\:00.0-card" 
                ;;
            *)
        # If no screen detected, run as default
                export KWIN_DRM_DEVICES="/dev/dri/by-path/pci-0000\:00\:02.0-card:/dev/dri/by-path/pci-0000\:01\:00.0-card"
                ;;
        esac
        ;;
    *)
    	# If no screen detected run as default
        export KWIN_DRM_DEVICES="/dev/dri/by-path/pci-0000\:00\:02.0-card:/dev/dri/by-path/pci-0000\:01\:00.0-card" 
        ;;
esac
