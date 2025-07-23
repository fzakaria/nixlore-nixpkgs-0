From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: fix shell session outputs being piped to syslog
Date: Wed, 23 Jul 2025 23:09:37 +0000
Message-ID: <427541.c3111046240@nixpkgs.nixlore.dev>
In-Reply-To: <427541@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541#issuecomment-3111046240
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appear to have run into with issue with the NixOS test (only) on `aarch64-linux`, but I can’t judge whether it is even related to this change:
```
machine # [  296.775280] xserver-wrapper[1032]: X.Org X Server 1.21.1.18                                                                                                                    
machine # [  296.803293] xserver-wrapper[1032]: X Protocol Version 11, Revision 0                                                                                                           
machine # [  296.999542] xserver-wrapper[1032]: Current Operating System: Linux machine 6.12.39 #1-NixOS SMP Thu Jul 17 16:37:24 UTC 2025 aarch64                                           
machine # [  297.090629] xserver-wrapper[1032]: Kernel command line: console=ttyAMA0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 lsm=landlock,yama,
bpf init=/nix/store/1hf75g7ba702v0gf5y5x96p40j0wnpin-nixos-system-machine-test/init regInfo=/nix/store/31jh6s2wd27x2fzbriamfinx7259qfnk-closure-info/registration console=ttyAMA0,115200n8 c
onsole=tty0                                                                                                                                                                                 
machine # [  297.122174] xserver-wrapper[1032]:                                                                                                                                             
machine # [  297.153130] xserver-wrapper[1032]: Current version of pixman: 0.46.2                                                                                                           
machine # [  297.155795] xserver-wrapper[1032]:         Before reporting problems, check http://wiki.x.org                                                                                  
machine # [  297.189692] xserver-wrapper[1032]:         to make sure that you have the latest version.                                                                                      
machine # [  297.192057] xserver-wrapper[1032]: Markers: (--) probed, (**) from config file, (==) default setting,                                                                          
machine # [  297.217444] xserver-wrapper[1032]:         (++) from command line, (!!) notice, (II) informational,                                                                            
machine # [  297.242651] xserver-wrapper[1032]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.                                                                       
machine # [  297.267549] xserver-wrapper[1032]: (++) Log file: "/dev/null", Time: Wed Jul 23 22:58:27 2025                                                                                  
machine # [  297.286354] xserver-wrapper[1032]: (++) Using config file: "/nix/store/z77grpllmyr0khzpfblhfj9jrw1p2zma-xserver.conf"                                                          
machine # [  297.288457] xserver-wrapper[1032]: (==) Using config directory: "/etc/X11/xorg.conf.d"                                                                                         
machine # [  297.290150] xserver-wrapper[1032]: (==) Using system config directory "/nix/store/r3xg6k931i7f8d2vknkip6b5rvdbi76g-xorg-server-21.1.18/share/X11/xorg.conf.d"                  
machine # [  297.321992] xserver-wrapper[1032]: (==) ServerLayout "Layout[all]"                                                                                                             
machine # [  297.390980] xserver-wrapper[1032]: (**) |-->Screen "Screen-modesetting[0]" (0)                                                                                                 
machine # [  297.393324] xserver-wrapper[1032]: (**) |   |-->Monitor "Monitor[0]"                                                                                                           
machine # [  297.415191] xserver-wrapper[1032]: (**) |   |-->Device "Device-modesetting[0]"                                                                                                 
machine # [  297.458584] xserver-wrapper[1032]: (**) Option "DontZap" "on"                                                                                                                  
machine # [  297.473333] xserver-wrapper[1032]: (**) Option "AllowMouseOpenFail" "on"                                                                                                       
machine # [  297.475346] xserver-wrapper[1032]: (**) Allowing byte-swapped clients                                                                                                          
machine # [  297.489935] xserver-wrapper[1032]: (==) Automatically adding devices                                                                                                           
machine # [  297.491679] xserver-wrapper[1032]: (==) Automatically enabling devices                                                                                                         
machine # [  297.518205] xserver-wrapper[1032]: (==) Automatically adding GPU devices                                                                                                       
machine # [  297.542005] xserver-wrapper[1032]: (==) Automatically binding GPU devices                                                                                                      
machine # [  297.549172] xserver-wrapper[1032]: (==) Max clients allowed: 256, resource mask: 0x1fffff                                                                                      
machine # [  297.638299] xserver-wrapper[1032]: (**) FontPath set to:                                                                                                                       
machine # [  297.650483] xserver-wrapper[1032]:         /nix/store/48ahwna66pln6kgcg27jfnyjlhiwsxfr-font-cursor-misc-1.0.4/lib/X11/fonts/misc,                                              
machine # [  297.670210] xserver-wrapper[1032]:         /nix/store/l0x34zd57i636md6x7cs4awx36ik9jw6-font-misc-misc-1.1.3/lib/X11/fonts/misc,                                                
machine # [  297.693898] xserver-wrapper[1032]:         /nix/store/zrz2vh1rhhc1xbhgangvww2bvxdab8ij-unifont-16.0.03/share/fonts,                                                            
machine # [  297.721020] xserver-wrapper[1032]:         /nix/store/zrg1h0ggk4zahd0irl7y0xlplphm82d6-font-adobe-100dpi-1.0.4/lib/X11/fonts/100dpi,                                           
machine # [  297.808982] xserver-wrapper[1032]:         /nix/store/igyanyh4633v8jm70pbgfwb50nzka2gw-font-adobe-75dpi-1.0.4/lib/X11/fonts/75dpi                                              
machine # [  297.811243] xserver-wrapper[1032]: (**) ModulePath set to "/nix/store/r3xg6k931i7f8d2vknkip6b5rvdbi76g-xorg-server-21.1.18/lib/xorg/modules,/nix/store/0khnaf7s2nfb87k4lyqm6wgn
i17qncs1-xf86-input-evdev-2.11.0/lib/xorg/modules,/nix/store/3kikzj1drracc7wk0jdzr1cspdlj1qwy-xf86-input-libinput-1.5.0/lib/xorg/modules"                                                   
machine # [  297.854700] xserver-wrapper[1032]: (II) The server relies on udev to provide the list of input devices.                                                                        
machine # [  297.870872] xserver-wrapper[1032]:         If no devices become available, reconfigure udev or disable AutoAddDevices.                                                         
machine # [  297.873494] xserver-wrapper[1032]: (II) Loader magic: 0x680e30                                                                                                                 
machine # [  297.877200] xserver-wrapper[1032]: (II) Module ABI versions:                                                                                                                   
machine # [  297.953534] xserver-wrapper[1032]:         X.Org ANSI C Emulation: 0.4                                                                                                         
machine # [  297.956000] xserver-wrapper[1032]:         X.Org Video Driver: 25.2                                                                                                            
machine # [  297.983458] xserver-wrapper[1032]:         X.Org XInput driver : 24.4                                                                                                          
machine # [  298.017151] xserver-wrapper[1032]:         X.Org Server Extension : 10.0                                                                                                       
machine # [  298.019166] xserver-wrapper[1032]: (++) using VT number 2                                                                                                                      
machine # [  298.053277] xserver-wrapper[1032]: (--) controlling tty is VT number 2, auto-enabling KeepTty                                                                                  
machine # [  298.071999] xserver-wrapper[1032]: (II) systemd-logind: took control of session /org/freedesktop/login1/session/_31                                                            
machine # [  298.095219] xserver-wrapper[1032]: (II) xfree86: Adding drm device (/dev/dri/card0)                                                                                            
machine # [  298.174917] xserver-wrapper[1032]: (II) Platform probe for /sys/devices/platform/4010000000.pcie/pci0000:00/0000:00:09.0/drm/card0                                             
machine # [  298.242066] xserver-wrapper[1032]: (EE) systemd-logind: failed to take device /dev/dri/card0: No such device                                                                   
machine # [  298.244567] xserver-wrapper[1032]: (--) PCI: (0@0:9:0) 1af4:1050:1af4:1100 rev 1, Mem @ 0x10088000/4096, 0x8000020000/16384                                                    
machine # [  298.271434] xserver-wrapper[1032]: (II) no primary bus or device found                                                                                                         
machine # [  298.286279] xserver-wrapper[1032]: (II) "glx" will be loaded by default.                                                                                                       
machine # [  298.288044] xserver-wrapper[1032]: (II) LoadModule: "glx"                                                                                                                      
machine # [  298.289534] xserver-wrapper[1032]: (II) Loading /nix/store/r3xg6k931i7f8d2vknkip6b5rvdbi76g-xorg-server-21.1.18/lib/xorg/modules/extensions/libglx.so                          
machine # [  298.910653] xserver-wrapper[1032]: (II) Module glx: vendor="X.Org Foundation"                                                                                                  
machine # [  298.966566] xserver-wrapper[1032]:         compiled for 1.21.1.18, module version = 1.0.0                                                                                      
machine # [  298.982222] xserver-wrapper[1032]:         ABI class: X.Org Server Extension, version 10.0                                                                                     
machine # [  299.010532] xserver-wrapper[1032]: (II) LoadModule: "modesetting"                                                                                                              
machine # [  299.065082] xserver-wrapper[1032]: (II) Loading /nix/store/r3xg6k931i7f8d2vknkip6b5rvdbi76g-xorg-server-21.1.18/lib/xorg/modules/drivers/modesetting_drv.so                    
machine # [  299.093324] xserver-wrapper[1032]: (II) Module modesetting: vendor="X.Org Foundation"                                                                                          
machine # [  299.095524] xserver-wrapper[1032]:         compiled for 1.21.1.18, module version = 1.21.1                                                                                     
machine # [  299.139462] xserver-wrapper[1032]:         Module class: X.Org Video Driver                                                                                                    
machine # [  299.168045] xserver-wrapper[1032]:         ABI class: X.Org Video Driver, version 25.2                                                                                         
machine # [  299.170053] xserver-wrapper[1032]: (II) modesetting: Driver for Modesetting Kernel Drivers: kms                                                                                
machine # [  299.183112] xserver-wrapper[1032]: (WW) Falling back to old probe method for modesetting                                                                                       
machine # [  299.251802] xserver-wrapper[1032]: (EE) open /dev/dri/card0: Permission denied                                                                                                 
machine # [  299.263839] xserver-wrapper[1032]: (WW) Falling back to old probe method for modesetting                                                                                       
machine # [  299.279010] xserver-wrapper[1032]: (EE) open /dev/dri/card0: Permission denied                                                                                                 
machine # [  299.490341] xserver-wrapper[1032]: (EE) No devices detected.                                                                                                                   
machine # [  299.521572] xserver-wrapper[1032]: (EE)                                                                                                                                        
machine # [  299.523577] xserver-wrapper[1032]: Fatal server error:                                                                                                                         
machine # [  299.579474] xserver-wrapper[1032]: (EE) no screens found(EE)                                                                                                                   
machine # [  299.602507] xserver-wrapper[1032]: (EE)                                                                                                                                        
machine # [  299.613699] xserver-wrapper[1032]: Please consult the The X.Org Foundation support                                                                                             
machine # [  299.615776] xserver-wrapper[1032]:          at http://wiki.x.org                                                                                                               
machine # [  299.646901] xserver-wrapper[1032]:  for help.                                                                                                                                  
machine # [  299.666539] xserver-wrapper[1032]: (EE) Please also check the log file at "/dev/null" for additional information.                                                              
machine # [  299.679739] xserver-wrapper[1032]: (EE)                                                                                                                                        
machine # [  299.703892] xserver-wrapper[1032]: (EE) Server terminated with error (1). Closing log file.                                                                                    
machine # xwininfo: error: unable to open display ":0.0"                                                                                                                                    
machine: output:                                                                                                                                                                            
!!! Traceback (most recent call last):                                                                                                                                                      
!!!   File "<string>", line 13, in <module>                                                                                                                                                 
!!!     machine.wait_for_window("^IceWM ")                                                                                                                                                  
!!!                                                                                                                                                                                         
!!! RequestedAssertionFailed: command `xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'` failed (exit code 1)                                                        
```
Full build log: [6588bqk61jv071qdgiq7rgr7x869y60k-vm-test-run-ly.drv.txt](https://github.com/user-attachments/files/21396321/6588bqk61jv071qdgiq7rgr7x869y60k-vm-test-run-ly.drv.txt)
