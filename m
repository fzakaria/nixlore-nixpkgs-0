From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.nspawn-interactive: use standard wait timeouts
Date: Mon, 02 Nov 2026 22:58:44 +0000
Message-ID: <578540.c6590627909@nixpkgs.nixlore.dev>
In-Reply-To: <578540@nixpkgs.nixlore.dev>
References: <578540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578540#issuecomment-6590627909
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for not getting back earlier, full log below:

Output of failing run
```
checking outputs of '/nix/store/yr1hn62rlqd68hnwi4j52d27k8qnvy45-container-test-run-nspawn-interactive.drv'...
[0.00s] Machine state will be reset. To keep it, pass --keep-machine-state
[0.00s] start all VLans
[0.00s] (finished: start all VLans, in 0.00 seconds)
Initializing machine ID from random generator.
[0.02s] Test will time out and terminate in 3600.0 seconds
[0.02s] run the VM test script
additionally exposed symbols:
    machine,
    ,
    start_all, test_script, machines, machines_qemu, machines_nspawn, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, BaseMachine, QemuMachine, NspawnMachine, t, debug, dump_machine_ssh
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Multiple symbols for level 1/group 1 on key <FK23>
>                   Using F23, ignoring XF86TouchpadOff
> Warning:          Symbol map for key <FK23> redefined
>                   Using last definition for conflicting fields
> Warning:          Symbol map for key <FK24> redefined
>                   Using last definition for conflicting fields
> Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOn
> Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOff
> Warning:          Could not resolve keysym XF86ActionOnSelection
> Warning:          Could not resolve keysym XF86ContextualInsert
> Warning:          Could not resolve keysym XF86ContextualQuery
Errors from xkbcomp are not fatal to the X server
[1.03s] start all VLans
[1.03s] (finished: start all VLans, in 0.00 seconds)
[1.03s] machine: deleting machine state directory /build/vm-state-machine
[1.03s] machine: if you want to keep the machine state, pass --keep-machine-state
[1.03s] machine: systemd-nspawn running (pid 50)
[1.03s] machine: Waiting for journal at /build/vm-state-machine/var/log/journal...
[1.03s] machine: waiting for the X11 server
[1.03s] subtest: type through the viewer
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Multiple symbols for level 1/group 1 on key <FK23>
>                   Using F23, ignoring XF86TouchpadOff
> Warning:          Symbol map for key <FK23> redefined
>                   Using last definition for conflicting fields
> Warning:          Symbol map for key <FK24> redefined
>                   Using last definition for conflicting fields
> Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOn
> Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOff
> Warning:          Could not resolve keysym XF86ActionOnSelection
> Warning:          Could not resolve keysym XF86ContextualInsert
> Warning:          Could not resolve keysym XF86ContextualQuery
Errors from xkbcomp are not fatal to the X server
Note: in a future version of systemd-nspawn the default set of permitted socket address families will be restricted to AF_INET, AF_INET6 and AF_UNIX. Use --restrict-address-families= to configure the set of permitted socket address families, or set RestrictAddressFamilies= in a .nspawn file.
░ Spawning container machine on /build/vm-state-machine.
machine # [70950.314630] machine systemd-journald[58]: Journal started
machine # [70950.314664] machine systemd-journald[58]: Runtime Journal (/run/log/journal/b714e923afc446a09cec5523a8c2e013) is 8M, max 797.9M, 789.9M free.
machine # [70950.329689] machine systemd[1]: Finished Apply Kernel Variables.
machine # [70950.341140] machine systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
machine # [70950.353674] machine systemd[1]: Starting Flush Journal to Persistent Storage...
machine # [70950.354110] machine systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [70950.367178] machine systemd-journald[58]: Time spent on flushing to /var/log/journal/b714e923afc446a09cec5523a8c2e013 is 650us for 6 entries.
machine # [70950.367178] machine systemd-journald[58]: System Journal (/var/log/journal/b714e923afc446a09cec5523a8c2e013) is 512B, max 4G, 3.9G free.
machine # [70950.377275] machine systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [70950.377414] machine systemd[1]: Finished Firewall.
machine # [70950.378048] machine systemd[1]: Reached target Preparation for Local File Systems.
machine # [70950.378115] machine systemd[1]: Rule-based Manager for Device Events and Files skipped, unmet condition check ConditionPathIsReadWrite=/sys
machine # [70950.387843] machine systemd[1]: Finished Flush Journal to Persistent Storage.
machine # [70951.315019] machine systemd[1]: Mounting /run/wrappers...
machine # [70951.336766] machine systemd[1]: Mounted /run/wrappers.
machine # [70951.337156] machine systemd[1]: Reached target Local File Systems.
machine # [70951.337647] machine systemd[1]: Listening on Boot Loader Control Service Socket.
machine # [70951.338149] machine systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [70951.338172] machine systemd[1]: Update Boot Loader Random Seed skipped, unmet condition check ConditionVirtualization=!container
machine # [70951.338671] machine systemd[1]: Starting Save Transient machine-id to Disk...
machine # [70951.339051] machine systemd[1]: Starting Create System Files and Directories...
machine # [70951.355532] machine systemd-tmpfiles[162]: Cannot set file attributes for '/var/empty', value=0x00000010, mask=0x00000010, ignoring: Operation not permitted
machine # [70951.355638] machine systemd-tmpfiles[162]: fchmod() of /var/log/journal failed: Operation not permitted
machine # [70951.355759] machine systemd-tmpfiles[162]: fchmod() of /var/log/journal/b714e923afc446a09cec5523a8c2e013 failed: Operation not permitted
machine # [70951.355904] machine systemd-tmpfiles[162]: fchmod() of /run/log/journal failed: Operation not permitted
machine # [70951.357574] machine suid-sgid-wrappers-start[169]: chmod: changing permissions of '/run/wrappers/wrappers.zjFfB885E0/chsh': Operation not permitted
machine # [70951.361473] machine systemd[1]: suid-sgid-wrappers.service: Main process exited, code=exited, status=1/FAILURE
machine # [70951.361502] machine systemd[1]: suid-sgid-wrappers.service: Failed to read pids.max for control group /system.slice/suid-sgid-wrappers.service, ignoring: No data available
machine # [70951.361520] machine systemd[1]: suid-sgid-wrappers.service: Failed to read pids.max for control group /system.slice/suid-sgid-wrappers.service, ignoring: No data available
machine # [70951.361532] machine systemd[1]: suid-sgid-wrappers.service: Failed with result 'exit-code'.
machine # [70951.361608] machine systemd[1]: Failed to start Create SUID/SGID Wrappers.
machine # [70951.361767] machine systemd[1]: Finished Create System Files and Directories.
machine # [70951.384284] machine systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
machine # [70951.385017] machine systemd[1]: Finished Save Transient machine-id to Disk.
machine # [70951.386437] machine systemd[1]: Starting Rebuild Journal Catalog...
machine # [70951.386882] machine systemd[1]: Starting Record System Boot/Shutdown in UTMP...
machine # [70951.398933] machine systemd[1]: Finished Record System Boot/Shutdown in UTMP.
machine # [70951.403844] machine systemd[1]: Finished Rebuild Journal Catalog.
machine # [70951.404460] machine systemd[1]: Starting Update is Completed...
machine # [70951.409529] machine systemd[1]: Finished Update is Completed.
machine # [70951.409626] machine systemd[1]: Reached target System Initialization.
machine # [70951.409662] machine systemd[1]: Discard unused filesystem blocks once a week skipped, unmet condition check ConditionVirtualization=!container
machine # [70951.409680] machine systemd[1]: Started Daily Cleanup of Temporary Directories.
machine # [70951.409691] machine systemd[1]: Reached target Timer Units.
machine # [70951.409747] machine systemd[1]: Listening on D-Bus System Message Bus Socket.
machine # [70951.410612] machine systemd[1]: Listening on Authorization Manager Agent Helper.
machine # [70951.410672] machine systemd[1]: Listening on Virtual Machine and Container Registration Service Socket.
machine # [70951.410684] machine systemd[1]: Reached target Socket Units.
machine # [70951.410704] machine systemd[1]: Reached target Basic System.
machine # [70951.411291] machine systemd[1]: Starting Import lastlog data into lastlog2 database...
machine # [70951.411859] machine systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [70951.412251] machine systemd[1]: Starting resolvconf update...
machine # [70951.420783] machine systemd[1]: Finished Import lastlog data into lastlog2 database.
machine # [70951.436990] machine systemd[1]: nscd.service: Failed to read pids.max for control group /system.slice/nscd.service, ignoring: No data available
machine # [70951.437011] machine systemd[1]: nscd.service: Deactivated successfully.
machine # [70951.437097] machine systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [70951.438150] machine systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [70951.443246] machine resolvconf-start[236]: setfacl: /run/resolvconf: Operation not supported
machine # [70951.443382] machine resolvconf-start[236]: setfacl: /run/resolvconf/keys: Operation not supported
machine # [70951.443501] machine systemd[1]: resolvconf.service: Main process exited, code=exited, status=1/FAILURE
machine # [70951.443527] machine systemd[1]: resolvconf.service: Failed to read pids.max for control group /system.slice/resolvconf.service, ignoring: No data available
machine # [70951.443546] machine systemd[1]: resolvconf.service: Failed to read pids.max for control group /system.slice/resolvconf.service, ignoring: No data available
machine # [70951.443558] machine systemd[1]: resolvconf.service: Failed with result 'exit-code'.
machine # [70951.453146] machine systemd[1]: Failed to start resolvconf update.
machine # [70951.453547] machine systemd[1]: Reached target Preparation for Network.
machine # [70951.454129] machine systemd[1]: Starting Extra networking commands....
machine # [70951.481274] machine systemd[1]: Finished Extra networking commands..
machine # [70951.481372] machine systemd[1]: Reached target Network.
machine # [70951.554645] machine nsncd[228]: Nov 02 22:54:48.410 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
machine # [70951.554609] machine systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [70951.554649] machine systemd[1]: Reached target Host and Network Name Lookups.
machine # [70951.554688] machine systemd[1]: Reached target User and Group Name Lookups.
machine # [70951.555262] machine systemd[1]: Starting Accounts Service...
machine # [70951.555783] machine systemd[1]: Starting User Login Management...
machine # [70951.556127] machine systemd[1]: Starting Permit User Sessions...
machine # [70951.568495] machine systemd[1]: Finished Permit User Sessions.
machine # [70951.569260] machine systemd[1]: Started Console Getty.
machine # [70951.569282] machine systemd[1]: Reached target Login Prompts.
machine # [70952.282698] machine systemd-logind[297]: New seat seat0.
machine # [70952.283651] machine systemd[1]: Starting D-Bus System Message Bus...
machine # [70952.283836] machine systemd[1]: Started User Login Management.
machine # [70952.284471] machine systemd[1]: Starting Display Manager...
machine # [70952.284962] machine systemd[1]: Starting linger-users.service...
machine # [70952.300451] machine systemd[1]: linger-users.service: Failed to read pids.max for control group /system.slice/linger-users.service, ignoring: No data available
machine # [70952.300485] machine systemd[1]: linger-users.service: Failed to read pids.max for control group /system.slice/linger-users.service, ignoring: No data available
machine # [70952.300507] machine systemd[1]: linger-users.service: Deactivated successfully.
machine # [70952.300632] machine systemd[1]: Finished linger-users.service.
machine # [70952.301776] machine systemd[1]: Reached target Multi-User System.
machine # [70952.309260] machine display-manager[314]: [+0.00s] DEBUG: Logging to /var/log/lightdm/lightdm.log
machine # [70952.309260] machine display-manager[314]: [+0.00s] DEBUG: Starting Light Display Manager 1.33.1, UID=0 PID=314
machine # [70952.309260] machine display-manager[314]: [+0.00s] DEBUG: Loading configuration dirs from /nix/store/473dhvk40b92qshlxq6i78a0aalvp0fz-desktops/share/lightdm/lightdm.conf.d
machine # [70952.309472] machine display-manager[314]: [+0.00s] DEBUG: Loading configuration dirs from /etc/xdg/lightdm/lightdm.conf.d
machine # [70952.309472] machine display-manager[314]: [+0.00s] DEBUG: Loading configuration from /etc/lightdm/lightdm.conf
machine # [70952.309472] machine display-manager[314]: [+0.00s] DEBUG: Registered seat module local
machine # [70952.309472] machine display-manager[314]: [+0.00s] DEBUG: Registered seat module xremote
machine # [70952.309472] machine display-manager[314]: [+0.00s] DEBUG: Using D-Bus name org.freedesktop.DisplayManager
machine # [70952.309939] machine display-manager[314]: [+0.00s] DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
machine # [70952.549054] machine dbus-broker-launch[308]: Looking up NSS user entry for 'systemd-timesync'...
machine # [70952.549409] machine dbus-broker-launch[308]: NSS returned no entry for 'systemd-timesync'
machine # [70952.549409] machine dbus-broker-launch[308]: Invalid user-name in /nix/store/kryglyxdgzwwgq42m9v62z9rawsmbf55-system-path/share/dbus-1/system.d/org.freedesktop.timesync1.conf +16: user="systemd-timesync"
machine # [70952.549759] machine dbus-broker-launch[308]: Ignoring duplicate name 'org.freedesktop.Accounts' in service file '/nix/store/i7cjjw67sp69srs0rz7mwh0bv4f9d4r4-accountsservice-26.27.3/share/dbus-1/system-services/org.freedesktop.Accounts.service'
machine # [70952.549784] machine dbus-broker-launch[308]: Ignoring duplicate name 'org.freedesktop.PolicyKit1' in service file '/nix/store/grzwvihb641bhhbkw21jm92iq35jxm83-polkit-127/share/dbus-1/system-services/org.freedesktop.PolicyKit1.service'
machine # [70952.549954] machine systemd[1]: Started D-Bus System Message Bus.
machine # [70952.555048] machine dbus-broker-launch[308]: Ready
machine # [70952.555678] machine display-manager[314]: [+0.25s] DEBUG: Monitoring logind for seats
machine # [70952.555705] machine display-manager[314]: [+0.25s] DEBUG: New seat added from logind: seat0
machine # [70952.555738] machine display-manager[314]: [+0.25s] DEBUG: Seat seat0: Loading properties from config section Seat:*
machine # [70952.555738] machine display-manager[314]: [+0.25s] DEBUG: Seat seat0: Starting
machine # [70952.555738] machine display-manager[314]: [+0.25s] DEBUG: Seat seat0: Creating user session
machine # [70952.672358] machine accounts-daemon[296]: Unable to open /etc/tcb: No such file or directory
machine # [70952.672751] machine dbus-broker-launch[308]: Activation request for 'org.freedesktop.home1' failed: The systemd unit 'dbus-org.freedesktop.home1.service' could not be found.
machine # [70952.672832] machine accounts-daemon[296]: couldn't list homed users: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Could not activate remote peer 'org.freedesktop.home1': activation request failed: unknown unit
machine # [70952.675621] machine systemd[1]: Starting Authorization Manager...
machine # [70953.940920] machine polkitd[326]: Started polkitd version 127
machine # [70953.942968] machine systemd[1]: Started Authorization Manager.
machine # [70953.943380] machine accounts-daemon[296]: started daemon version 26.27.3
machine # [70953.943474] machine systemd[1]: Started Accounts Service.
machine # [70953.943616] machine display-manager[314]: [+1.63s] DEBUG: Loading users from org.freedesktop.Accounts
machine # [70953.943898] machine display-manager[314]: [+1.63s] DEBUG: Seat seat0: Creating display server of type x
machine # [70953.943926] machine display-manager[314]: [+1.63s] DEBUG: Seat seat0: Starting local X display
machine # [70953.943961] machine display-manager[314]: [+1.63s] DEBUG: XServer 0: Logging to /var/log/lightdm/x-0.log
machine # [70953.943989] machine display-manager[314]: [+1.63s] DEBUG: XServer 0: Writing X server authority to /var/run/lightdm/root/:0
machine # [70953.944032] machine display-manager[314]: [+1.63s] DEBUG: XServer 0: Launching X Server
machine # [70953.944271] machine display-manager[314]: [+1.64s] DEBUG: Launching process 336: /nix/store/j5qg3cq7gzn50dg1d7lhw32xdff8gr6h-xserver-wrapper :0 -seat seat0 -auth /var/run/lightdm/root/:0 -nolisten tcp
machine # [70953.944307] machine display-manager[314]: [+1.64s] DEBUG: XServer 0: Waiting for ready signal from X server :0
machine # [70953.944371] machine display-manager[314]: [+1.64s] DEBUG: Acquired bus name org.freedesktop.DisplayManager
machine # [70953.944444] machine display-manager[314]: [+1.64s] DEBUG: Registering seat with bus path /org/freedesktop/DisplayManager/Seat0
machine # [70953.945293] machine systemd[1]: Started Display Manager.
machine # [70953.945478] machine systemd[1]: Reached target Graphical Interface.
machine # [70953.945988] machine systemd[1]: Startup finished in 3.862s.
machine # [70953.961386] machine Xorg[336]: X.Org X Server 1.21.1.24
machine # [70953.961386] machine Xorg[336]: X Protocol Version 11, Revision 0
machine # [70953.961386] machine Xorg[336]: Current Operating System: Linux machine 6.18.59 #1-NixOS SMP PREEMPT_DYNAMIC Mon Oct 26 15:09:28 UTC 2026 x86_64
machine # [70953.961386] machine Xorg[336]: Kernel command line: init=/nix/store/0yl6813lj0h8nk7ci241gypdhz2jih1y-nixos-system-snens-26.05.8cad05a77aea/init nvme.noacpi=1 zfs.zfs_arc_max=10737418240 consoleblank=120 i915.fastboot=1 mem_sleep_default=deep nvme.noacpi=1 consoleblank=120 nohibernate root=fstab splash loglevel=4 lsm=landlock,yama,bpf
machine # [70953.961386] machine Xorg[336]:
machine # [70953.961386] machine Xorg[336]: Current version of pixman: 0.46.4
machine # [70953.961386] machine Xorg[336]:         Before reporting problems, check http://wiki.x.org
machine # [70953.961386] machine Xorg[336]:         to make sure that you have the latest version.
machine # [70953.961386] machine Xorg[336]: Markers: (--) probed, (**) from config file, (==) default setting,
machine # [70953.961386] machine Xorg[336]:         (++) from command line, (!!) notice, (II) informational,
machine # [70953.961386] machine Xorg[336]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
machine # [70953.961386] machine Xorg[336]: (++) Log file: "/var/log/X.0.log", Time: Mon Nov  2 22:54:50 2026
machine # [70953.961569] machine Xorg[336]: (++) Using config file: "/nix/store/n5h640dz7wrxif3aipnby67ckbl9nlvv-xserver.conf"
machine # [70953.961569] machine Xorg[336]: (==) Using config directory: "/etc/X11/xorg.conf.d"
machine # [70953.961569] machine Xorg[336]: (==) Using system config directory "/nix/store/6b3g7991mk805cs4vpr3d7w6c969l60n-xorg-server-21.1.24/share/X11/xorg.conf.d"
machine # [70953.961626] machine Xorg[336]: (==) ServerLayout "Layout[all]"
machine # [70953.961638] machine Xorg[336]: (**) |-->Screen "Screen-dummy[0]" (0)
machine # [70953.961649] machine Xorg[336]: (**) |   |-->Monitor "<default monitor>"
machine # [70953.961757] machine Xorg[336]: (**) |   |-->Device "Device-dummy[0]"
machine # [70953.961769] machine Xorg[336]: (==) No monitor specified for screen "Screen-dummy[0]".
machine # [70953.961769] machine Xorg[336]:         Using a default monitor configuration.
machine # [70953.961789] machine Xorg[336]: (**) Option "DontZap" "on"
machine # [70953.961801] machine Xorg[336]: (**) Option "AllowMouseOpenFail" "on"
machine # [70953.961801] machine Xorg[336]: (**) Allowing byte-swapped clients
machine # [70953.961820] machine Xorg[336]: (==) Automatically adding devices
machine # [70953.961820] machine Xorg[336]: (==) Automatically enabling devices
machine # [70953.961820] machine Xorg[336]: (==) Automatically adding GPU devices
machine # [70953.961820] machine Xorg[336]: (==) Automatically binding GPU devices
machine # [70953.961856] machine Xorg[336]: (==) Max clients allowed: 256, resource mask: 0x1fffff
machine # [70953.961856] machine Xorg[336]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/misc" does not exist.
machine # [70953.961876] machine Xorg[336]:         Entry deleted from font path.
machine # [70953.961876] machine Xorg[336]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/TTF" does not exist.
machine # [70953.961876] machine Xorg[336]:         Entry deleted from font path.
machine # [70953.961904] machine Xorg[336]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/OTF" does not exist.
machine # [70953.961904] machine Xorg[336]:         Entry deleted from font path.
machine # [70953.961904] machine Xorg[336]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/Type1" does not exist.
machine # [70953.961904] machine Xorg[336]:         Entry deleted from font path.
machine # [70953.961948] machine Xorg[336]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/100dpi" does not exist.
machine # [70953.961948] machine Xorg[336]:         Entry deleted from font path.
machine # [70953.961948] machine Xorg[336]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/75dpi" does not exist.
machine # [70953.961948] machine Xorg[336]:         Entry deleted from font path.
machine # [70953.961948] machine Xorg[336]: (**) FontPath set to:
machine # [70953.961948] machine Xorg[336]:         /nix/store/wd3ds9bczacq76k3cvmylj8y1bp6hi8a-font-cursor-misc-1.0.4/share/fonts/X11/misc,
machine # [70953.961948] machine Xorg[336]:         /nix/store/5s1y1mjn60ikaqbzd3hgpfrhfiy1k4px-font-misc-misc-1.1.3/share/fonts/X11/misc,
machine # [70953.961948] machine Xorg[336]:         /nix/store/7v47qc3p5gn83vbdrf0v43vvj2jf0a3r-font-adobe-100dpi-1.0.4/share/fonts/X11/100dpi,
machine # [70953.961948] machine Xorg[336]:         /nix/store/6gmixxy1aiph5728w330ifvrxw3nhjpm-font-adobe-75dpi-1.0.4/share/fonts/X11/75dpi
machine # [70953.961948] machine Xorg[336]: (**) ModulePath set to "/nix/store/1ri343bqmqkflf4rqhigjxch6r5ffvws-xf86-video-dummy-0.4.1/lib/xorg/modules,/nix/store/6b3g7991mk805cs4vpr3d7w6c969l60n-xorg-server-21.1.24/lib/xorg/modules,/nix/store/8wslkim6w306ip8nxk1lljxvpk9vhx69-xf86-input-evdev-2.11.0/lib/xorg/modules,/nix/store/ilzbni2w44h7pisvhgpyiiwakbs1irwy-xf86-input-libinput-1.5.0/lib/xorg/modules"
machine # [70953.961948] machine Xorg[336]: (II) The server relies on udev to provide the list of input devices.
machine # [70953.961948] machine Xorg[336]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
machine # [70953.962089] machine Xorg[336]: (II) Module ABI versions:
machine # [70953.962089] machine Xorg[336]:         X.Org ANSI C Emulation: 0.4
machine # [70953.962089] machine Xorg[336]:         X.Org Video Driver: 25.2
machine # [70953.962089] machine Xorg[336]:         X.Org XInput driver : 24.4
machine # [70953.962089] machine Xorg[336]:         X.Org Server Extension : 10.0
machine # [70953.962261] machine Xorg[336]: (EE) systemd-logind: failed to get session: PID 336 does not belong to any known session
machine # [70953.963164] machine Xorg[336]: (II) xfree86: Adding drm device (/dev/dri/card1)
machine # [70953.963181] machine Xorg[336]: (II) Platform probe for /sys/devices/pci0000:00/0000:00:02.0/drm/card1
machine # [70953.964278] machine Xorg[336]: (--) PCI:*(0@0:2:0) 8086:9a49:f111:0001 rev 1, Mem @ 0x605c000000/16777216, 0x4000000000/268435456, I/O @ 0x00003000/64, BIOS @ 0x????????/131072
machine # [70953.964304] machine Xorg[336]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
machine # [70953.964320] machine Xorg[336]: (II) "glx" will be loaded by default.
machine # [70953.964351] machine Xorg[336]: (II) LoadModule: "glx"
machine # [70953.964444] machine Xorg[336]: (II) Loading /nix/store/6b3g7991mk805cs4vpr3d7w6c969l60n-xorg-server-21.1.24/lib/xorg/modules/extensions/libglx.so
machine # [70953.965347] machine Xorg[336]: (II) Module glx: vendor="X.Org Foundation"
machine # [70953.965347] machine Xorg[336]:         compiled for 1.21.1.24, module version = 1.0.0
machine # [70953.965347] machine Xorg[336]:         ABI class: X.Org Server Extension, version 10.0
machine # [70953.965388] machine Xorg[336]: (II) LoadModule: "dummy"
machine # [70953.965405] machine Xorg[336]: (II) Loading /nix/store/1ri343bqmqkflf4rqhigjxch6r5ffvws-xf86-video-dummy-0.4.1/lib/xorg/modules/drivers/dummy_drv.so
machine # [70953.965463] machine Xorg[336]: (II) Module dummy: vendor="X.Org Foundation"
machine # [70953.965479] machine Xorg[336]:         compiled for 1.21.1.24, module version = 0.4.1
machine # [70953.965507] machine Xorg[336]:         Module class: X.Org Video Driver
machine # [70953.965507] machine Xorg[336]:         ABI class: X.Org Video Driver, version 25.2
machine # [70953.965507] machine Xorg[336]: (II) DUMMY: Driver for Dummy chipsets: dummy
machine # [70953.965507] machine Xorg[336]: (WW) Falling back to old probe method for dummy
machine # [70953.965545] machine Xorg[336]: (WW) VGA arbiter: cannot open kernel arbiter, no multi-card support
machine # [70953.965545] machine Xorg[336]: (II) DUMMY(0): Chipset is a DUMMY
machine # [70953.965545] machine Xorg[336]: (==) DUMMY(0): Depth 24, (--) framebuffer bpp 32
machine # [70953.965545] machine Xorg[336]: (==) DUMMY(0): RGB weight 888
machine # [70953.965585] machine Xorg[336]: (==) DUMMY(0): Default visual is TrueColor
machine # [70953.965585] machine Xorg[336]: (==) DUMMY(0): Using gamma correction (1.0, 1.0, 1.0)
machine # [70953.965585] machine Xorg[336]: (DB) xf86MergeOutputClassOptions unsupported bus type 0
machine # [70953.965585] machine Xorg[336]: (--) DUMMY(0): VideoRAM: 4096 kByte
machine # [70953.965585] machine Xorg[336]: (--) DUMMY(0): Max Clock: 300000 kHz
machine # [70953.965585] machine Xorg[336]: (II) DUMMY(0): <default monitor>: Using default hsync range of 31.50-48.00 kHz
machine # [70953.965644] machine Xorg[336]: (II) DUMMY(0): <default monitor>: Using default vrefresh range of 50.00-70.00 Hz
machine # [70953.965644] machine Xorg[336]: (II) DUMMY(0): <default monitor>: Using default maximum pixel clock of 65.00 MHz
machine # [70953.965644] machine Xorg[336]: (II) DUMMY(0): Clock range:  11.00 to 300.00 MHz
machine # [70953.965644] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x350" (vrefresh out of range)
machine # [70953.965644] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x175" (vrefresh out of range)
machine # [70953.965644] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x400" (vrefresh out of range)
machine # [70953.965644] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x200" (vrefresh out of range)
machine # [70953.965644] machine Xorg[336]: (II) DUMMY(0): Not using default mode "720x400" (vrefresh out of range)
machine # [70953.965644] machine Xorg[336]: (II) DUMMY(0): Not using default mode "360x200" (vrefresh out of range)
machine # [70953.965644] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x480" (vrefresh out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x240" (vrefresh out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x480" (vrefresh out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x240" (vrefresh out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x480" (vrefresh out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x240" (vrefresh out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (vrefresh out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "400x300" (vrefresh out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (vrefresh out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "400x300" (vrefresh out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "400x300" (hsync out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x768i" (vrefresh out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "512x384i" (vrefresh out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "512x384" (hsync out of range)
machine # [70953.965738] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "512x384" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "512x384" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1152x864" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "576x432" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x960" (insufficient memory for mode)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x480" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x960" (insufficient memory for mode)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x480" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x1024" (insufficient memory for mode)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x512" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x1024" (insufficient memory for mode)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x512" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x1024" (insufficient memory for mode)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x512" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70953.965880] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1792x1344" (insufficient memory for mode)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "896x672" (hsync out of range)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1792x1344" (insufficient memory for mode)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "896x672" (hsync out of range)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1856x1392" (insufficient memory for mode)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "928x696" (hsync out of range)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1856x1392" (insufficient memory for mode)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "928x696" (hsync out of range)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1440" (insufficient memory for mode)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x720" (hsync out of range)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1440" (insufficient memory for mode)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x720" (hsync out of range)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "832x624" (hsync out of range)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "416x312" (hsync out of range)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1400x1050" (insufficient memory for mode)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "700x525" (hsync out of range)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1400x1050" (insufficient memory for mode)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "700x525" (hsync out of range)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1440" (insufficient memory for mode)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x720" (hsync out of range)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2048x1536" (insufficient memory for mode)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2048x1536" (insufficient memory for mode)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2048x1536" (insufficient memory for mode)
machine # [70953.966111] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x360" (hsync out of range)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x180" (bad mode clock/interlace/doublescan)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x360" (hsync out of range)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x180" (bad mode clock/interlace/doublescan)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "720x405" (hsync out of range)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "360x202" (bad mode clock/interlace/doublescan)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "720x405" (hsync out of range)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "360x202" (hsync out of range)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "864x486" (hsync out of range)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "432x243" (hsync out of range)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "864x486" (hsync out of range)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "432x243" (hsync out of range)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x540" (monitor doesn't support reduced blanking)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x576" (monitor doesn't support reduced blanking)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x720" (monitor doesn't support reduced blanking)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x720" (mode clock too high)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1368x768" (insufficient memory for mode)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1368x768" (insufficient memory for mode)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x900" (insufficient memory for mode)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x450" (hsync out of range)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x900" (insufficient memory for mode)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x450" (hsync out of range)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1080" (insufficient memory for mode)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x540" (hsync out of range)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1080" (insufficient memory for mode)
machine # [70953.966340] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x540" (hsync out of range)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2048x1152" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x576" (hsync out of range)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2048x1152" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x576" (hsync out of range)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2560x1440" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x720" (hsync out of range)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2560x1440" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x720" (hsync out of range)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2880x1620" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1440x810" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2880x1620" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1440x810" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "3200x1800" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x900" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "3200x1800" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x900" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "3840x2160" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1080" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "3840x2160" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1080" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "4096x2304" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2048x1152" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "4096x2304" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2048x1152" (insufficient memory for mode)
machine # [70953.966579] machine Xorg[336]: (II) DUMMY(0): Not using default mode "5120x2880" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2560x1440" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "5120x2880" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2560x1440" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "7680x4320" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "3840x2160" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "7680x4320" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "3840x2160" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "15360x8640" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "7680x4320" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "15360x8640" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "7680x4320" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x800" (hsync out of range)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x400" (hsync out of range)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x800" (hsync out of range)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x400" (hsync out of range)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1400x900" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "700x450" (hsync out of range)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1400x900" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "700x450" (hsync out of range)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1680x1050" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "840x525" (hsync out of range)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1680x1050" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "840x525" (hsync out of range)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1200" (insufficient memory for mode)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x600" (hsync out of range)
machine # [70953.966792] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1200" (insufficient memory for mode)
machine # [70953.967065] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x600" (hsync out of range)
machine # [70953.967065] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2560x1600" (insufficient memory for mode)
machine # [70953.967065] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x800" (hsync out of range)
machine # [70953.967065] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2560x1600" (insufficient memory for mode)
machine # [70953.967065] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x800" (hsync out of range)
machine # [70953.967065] machine Xorg[336]: (II) DUMMY(0): Virtual size is 1024x768 (pitch 1024)
machine # [70953.967065] machine Xorg[336]: (**) DUMMY(0): *Default mode "1024x768": 65.0 MHz, 48.4 kHz, 60.0 Hz
machine # [70953.967065] machine Xorg[336]: (II) DUMMY(0): Modeline "1024x768"x60.0   65.00  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.4 kHz zd)
machine # [70953.967065] machine Xorg[336]: (**) DUMMY(0):  Default mode "1024x576": 46.5 MHz, 35.9 kHz, 59.9 Hz
machine # [70953.967065] machine Xorg[336]: (II) DUMMY(0): Modeline "1024x576"x59.9   46.50  1024 1064 1160 1296  576 579 584 599 -hsync +vsync (35.9 kHz d)
machine # [70953.967065] machine Xorg[336]: (**) DUMMY(0):  Default mode "960x540": 40.8 MHz, 33.5 kHz, 59.6 Hz
machine # [70953.967065] machine Xorg[336]: (II) DUMMY(0): Modeline "960x540"x59.6   40.75  960 992 1088 1216  540 543 548 562 -hsync +vsync (33.5 kHz d)
machine # [70953.967065] machine Xorg[336]: (**) DUMMY(0):  Default mode "800x600": 40.0 MHz, 37.9 kHz, 60.3 Hz
machine # [70953.967065] machine Xorg[336]: (II) DUMMY(0): Modeline "800x600"x60.3   40.00  800 840 968 1056  600 601 605 628 +hsync +vsync (37.9 kHz d)
machine # [70953.967065] machine Xorg[336]: (**) DUMMY(0):  Default mode "800x600": 36.0 MHz, 35.2 kHz, 56.2 Hz
machine # [70953.967065] machine Xorg[336]: (II) DUMMY(0): Modeline "800x600"x56.2   36.00  800 824 896 1024  600 601 603 625 +hsync +vsync (35.2 kHz d)
machine # [70953.967065] machine Xorg[336]: (**) DUMMY(0):  Default mode "640x480": 25.2 MHz, 31.5 kHz, 59.9 Hz
machine # [70953.967065] machine Xorg[336]: (II) DUMMY(0): Modeline "640x480"x59.9   25.18  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz d)
machine # [70953.967065] machine Xorg[336]: (**) DUMMY(0):  Default mode "684x384": 42.6 MHz, 47.8 kHz, 59.9 Hz (D)
machine # [70953.967065] machine Xorg[336]: (II) DUMMY(0): Modeline "684x384"x59.9   42.62  684 720 788 892  384 385 390 399 doublescan -hsync +vsync (47.8 kHz d)
machine # [70953.967065] machine Xorg[336]: (**) DUMMY(0):  Default mode "640x360": 37.2 MHz, 44.8 kHz, 59.9 Hz (D)
machine # [70953.967065] machine Xorg[336]: (II) DUMMY(0): Modeline "640x360"x59.9   37.25  640 672 736 832  360 361 364 374 doublescan -hsync +vsync (44.8 kHz d)
machine # [70953.967065] machine Xorg[336]: (**) DUMMY(0):  Default mode "512x384": 32.5 MHz, 48.4 kHz, 60.0 Hz (D)
machine # [70953.967282] machine Xorg[336]: (II) DUMMY(0): Modeline "512x384"x60.0   32.50  512 524 592 672  384 385 388 403 doublescan -hsync -vsync (48.4 kHz d)
machine # [70953.967282] machine Xorg[336]: (**) DUMMY(0):  Default mode "512x288": 23.2 MHz, 35.9 kHz, 60.0 Hz (D)
machine # [70953.967282] machine Xorg[336]: (II) DUMMY(0): Modeline "512x288"x60.0   23.25  512 532 580 648  288 289 292 299 doublescan -hsync +vsync (35.9 kHz d)
machine # [70953.967282] machine Xorg[336]: (**) DUMMY(0):  Default mode "512x288": 21.0 MHz, 35.5 kHz, 59.9 Hz (D)
machine # [70953.967282] machine Xorg[336]: (II) DUMMY(0): Modeline "512x288"x59.9   21.00  512 536 552 592  288 289 292 296 doublescan +hsync -vsync (35.5 kHz d)
machine # [70953.967282] machine Xorg[336]: (**) DUMMY(0):  Default mode "480x270": 18.6 MHz, 33.3 kHz, 59.8 Hz (D)
machine # [70953.967282] machine Xorg[336]: (II) DUMMY(0): Modeline "480x270"x59.8   18.62  480 504 520 560  270 271 274 278 doublescan +hsync -vsync (33.3 kHz d)
machine # [70953.967282] machine Xorg[336]: (**) DUMMY(0):  Default mode "480x270": 20.4 MHz, 33.5 kHz, 59.6 Hz (D)
machine # [70953.967282] machine Xorg[336]: (II) DUMMY(0): Modeline "480x270"x59.6   20.38  480 496 544 608  270 271 274 281 doublescan -hsync +vsync (33.5 kHz d)
machine # [70953.967282] machine Xorg[336]: (**) DUMMY(0):  Default mode "400x300": 20.0 MHz, 37.9 kHz, 60.3 Hz (D)
machine # [70953.967282] machine Xorg[336]: (II) DUMMY(0): Modeline "400x300"x60.3   20.00  400 420 484 528  300 300 302 314 doublescan +hsync +vsync (37.9 kHz d)
machine # [70953.967282] machine Xorg[336]: (**) DUMMY(0):  Default mode "400x300": 18.0 MHz, 35.2 kHz, 56.3 Hz (D)
machine # [70953.967282] machine Xorg[336]: (II) DUMMY(0): Modeline "400x300"x56.3   18.00  400 412 448 512  300 300 301 312 doublescan +hsync +vsync (35.2 kHz d)
machine # [70953.967282] machine Xorg[336]: (**) DUMMY(0):  Default mode "320x240": 12.6 MHz, 31.5 kHz, 60.1 Hz (D)
machine # [70953.967282] machine Xorg[336]: (II) DUMMY(0): Modeline "320x240"x60.1   12.59  320 328 376 400  240 245 246 262 doublescan -hsync -vsync (31.5 kHz d)
machine # [70953.967282] machine Xorg[336]: (==) DUMMY(0): DPI set to (96, 96)
machine # [70953.967282] machine Xorg[336]: (II) Loading sub module "fb"
machine # [70953.967282] machine Xorg[336]: (II) LoadModule: "fb"
machine # [70953.967282] machine Xorg[336]: (II) Module "fb" already built-in
machine # [70953.967282] machine Xorg[336]: (II) Loading sub module "ramdac"
machine # [70953.967282] machine Xorg[336]: (II) LoadModule: "ramdac"
machine # [70953.967282] machine Xorg[336]: (II) Module "ramdac" already built-in
machine # [70953.967282] machine Xorg[336]: (II) DUMMY(0): Output DUMMY0 has no monitor section
machine # [70953.967282] machine Xorg[336]: (II) DUMMY(0): Output DUMMY0 has no monitor section
machine # [70953.967282] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x5555558651b0) and output DUMMY0 (0x555555865c80)
machine # [70953.967282] machine Xorg[336]: (II) DUMMY(0): Output DUMMY1 has no monitor section
machine # [70953.967282] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x5555558660a0) and output DUMMY1 (0x555555866b70)
machine # [70953.967282] machine Xorg[336]: (II) DUMMY(0): Output DUMMY2 has no monitor section
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x555555866fb0) and output DUMMY2 (0x555555867a80)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Output DUMMY3 has no monitor section
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x555555867ea0) and output DUMMY3 (0x555555868970)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Output DUMMY4 has no monitor section
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x555555868dc0) and output DUMMY4 (0x555555869890)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Output DUMMY5 has no monitor section
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x555555869cb0) and output DUMMY5 (0x55555586a7c0)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Output DUMMY6 has no monitor section
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x55555586ac20) and output DUMMY6 (0x55555586b6f0)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Output DUMMY7 has no monitor section
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x55555586bb10) and output DUMMY7 (0x55555586c630)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Output DUMMY8 has no monitor section
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x55555586caa0) and output DUMMY8 (0x55555586d570)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Output DUMMY9 has no monitor section
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x55555586d990) and output DUMMY9 (0x55555586e4c0)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Output DUMMY10 has no monitor section
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x55555586e940) and output DUMMY10 (0x55555586f410)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Output DUMMY11 has no monitor section
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x55555586f830) and output DUMMY11 (0x555555870370)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Output DUMMY12 has no monitor section
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x555555870800) and output DUMMY12 (0x5555558712d0)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Output DUMMY13 has no monitor section
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x5555558716f0) and output DUMMY13 (0x555555872240)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Output DUMMY14 has no monitor section
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x5555558726e0) and output DUMMY14 (0x5555558731b0)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Output DUMMY15 has no monitor section
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x5555558735d0) and output DUMMY15 (0x555555874130)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Not using default mode "684x384" (doublescan mode not supported)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x360" (doublescan mode not supported)
machine # [70953.967547] machine Xorg[336]: (II) DUMMY(0): Not using default mode "512x384" (doublescan mode not supported)
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Not using default mode "512x288" (doublescan mode not supported)
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Not using default mode "512x288" (doublescan mode not supported)
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Not using default mode "480x270" (doublescan mode not supported)
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Not using default mode "480x270" (doublescan mode not supported)
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Not using default mode "400x300" (doublescan mode not supported)
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Not using default mode "400x300" (doublescan mode not supported)
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x240" (doublescan mode not supported)
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Printing probed modes for output DUMMY0
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Modeline "1024x768"x60.0   65.00  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.4 kHz UzdP)
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Modeline "1024x576"x59.9   46.50  1024 1064 1160 1296  576 579 584 599 -hsync +vsync (35.9 kHz d)
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Modeline "960x540"x59.6   40.75  960 992 1088 1216  540 543 548 562 -hsync +vsync (33.5 kHz d)
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Modeline "800x600"x60.3   40.00  800 840 968 1056  600 601 605 628 +hsync +vsync (37.9 kHz d)
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Modeline "800x600"x56.2   36.00  800 824 896 1024  600 601 603 625 +hsync +vsync (35.2 kHz d)
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Modeline "640x480"x59.9   25.18  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz d)
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY1
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY2
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY3
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY4
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY5
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY6
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY7
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY8
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY9
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY10
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY11
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY12
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY13
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY14
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY15
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Output DUMMY0 connected
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Output DUMMY1 disconnected
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Output DUMMY2 disconnected
machine # [70953.967824] machine Xorg[336]: (II) DUMMY(0): Output DUMMY3 disconnected
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Output DUMMY4 disconnected
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Output DUMMY5 disconnected
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Output DUMMY6 disconnected
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Output DUMMY7 disconnected
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Output DUMMY8 disconnected
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Output DUMMY9 disconnected
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Output DUMMY10 disconnected
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Output DUMMY11 disconnected
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Output DUMMY12 disconnected
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Output DUMMY13 disconnected
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Output DUMMY14 disconnected
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Output DUMMY15 disconnected
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Using user preference for initial modes
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Output DUMMY0 using initial mode 1024x768 +0+0
machine # [70953.968157] machine Xorg[336]: (II) DUMMY(0): Using 256 scanlines of offscreen memory
machine # [70953.968157] machine Xorg[336]: (==) DUMMY(0): Backing store enabled
machine # [70953.968157] machine Xorg[336]: (==) DUMMY(0): Silken mouse enabled
machine # [70953.968157] machine Xorg[336]: (II) Initializing extension Generic Event Extension
machine # [70953.968157] machine Xorg[336]: (II) Initializing extension SHAPE
machine # [70953.968157] machine Xorg[336]: (II) Initializing extension MIT-SHM
machine # [70953.968157] machine Xorg[336]: (II) Initializing extension XInputExtension
machine # [70953.968157] machine Xorg[336]: (II) Initializing extension XTEST
machine # [70953.968157] machine Xorg[336]: (II) Initializing extension BIG-REQUESTS
machine # [70953.968157] machine Xorg[336]: (II) Initializing extension SYNC
machine # [70953.968157] machine Xorg[336]: (II) Initializing extension XKEYBOARD
machine # [70953.968157] machine Xorg[336]: (II) Initializing extension XC-MISC
machine # [70953.968157] machine Xorg[336]: (II) Initializing extension SECURITY
machine # [70953.968157] machine Xorg[336]: (II) Initializing extension XFIXES
machine # [70953.968436] machine Xorg[336]: (II) Initializing extension RENDER
machine # [70953.968436] machine Xorg[336]: (II) Initializing extension RANDR
machine # [70953.968436] machine Xorg[336]: (II) Initializing extension COMPOSITE
machine # [70953.968436] machine Xorg[336]: (II) Initializing extension DAMAGE
machine # [70953.968478] machine Xorg[336]: (II) Initializing extension MIT-SCREEN-SAVER
machine # [70953.968494] machine Xorg[336]: (II) Initializing extension DOUBLE-BUFFER
machine # [70953.968546] machine Xorg[336]: (II) Initializing extension RECORD
machine # [70953.968598] machine Xorg[336]: (II) Initializing extension DPMS
machine # [70953.968610] machine Xorg[336]: (II) Initializing extension Present
machine # [70953.968662] machine Xorg[336]: (II) Initializing extension DRI3
machine # [70953.968672] machine Xorg[336]: (II) Initializing extension X-Resource
machine # [70953.968721] machine Xorg[336]: (II) Initializing extension XVideo
machine # [70953.968775] machine Xorg[336]: (II) Initializing extension XVideo-MotionCompensation
machine # [70953.968786] machine Xorg[336]: (II) Initializing extension GLX
machine # [70953.968843] machine Xorg[336]: (II) AIGLX: Screen 0 is not DRI2 capable
machine # [70953.969486] machine Xorg[336]: (II) IGLX: Loaded and initialized swrast
machine # [70953.969486] machine Xorg[336]: (II) GLX: Initialized DRISWRAST GL provider for screen 0
machine # [70953.969486] machine Xorg[336]: (II) Initializing extension XFree86-VidModeExtension
machine # [70953.969552] machine Xorg[336]: (II) Initializing extension XFree86-DGA
machine # [70953.969613] machine Xorg[336]: (II) Initializing extension XFree86-DRI
machine # [70953.969631] machine Xorg[336]: (II) Initializing extension DRI2
machine # [70953.969680] machine Xorg[336]: (II) DUMMY(0): Setting screen physical size to 270 x 203
machine # [70953.987452] machine Xorg[353]: The XKEYBOARD keymap compiler (xkbcomp) reports:
machine # [70953.987452] machine Xorg[353]: > Warning:          Multiple symbols for level 1/group 1 on key <FK23>
machine # [70953.987452] machine Xorg[353]: >                   Using F23, ignoring XF86TouchpadOff
machine # [70953.987452] machine Xorg[353]: > Warning:          Symbol map for key <FK23> redefined
machine # [70953.987452] machine Xorg[353]: >                   Using last definition for conflicting fields
machine # [70953.987452] machine Xorg[353]: > Warning:          Symbol map for key <FK24> redefined
machine # [70953.987452] machine Xorg[353]: >                   Using last definition for conflicting fields
machine # [70953.987885] machine Xorg[353]: > Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOn
machine # [70953.987885] machine Xorg[353]: > Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOff
machine # [70953.987885] machine Xorg[353]: > Warning:          Could not resolve keysym XF86ActionOnSelection
machine # [70953.987885] machine Xorg[353]: > Warning:          Could not resolve keysym XF86ContextualInsert
machine # [70953.987885] machine Xorg[353]: > Warning:          Could not resolve keysym XF86ContextualQuery
machine # [70953.988354] machine Xorg[353]: Errors from xkbcomp are not fatal to the X server
machine # [70954.006869] machine Xorg[336]: (II) config/udev: Adding drm device (/dev/dri/card1)
machine # [70954.006940] machine Xorg[336]: (II) xfree86: Adding drm device (/dev/dri/card1)
machine # [70954.006952] machine Xorg[336]: (II) Platform probe for /sys/devices/pci0000:00/0000:00:02.0/drm/card1
machine # [70954.012339] machine display-manager[314]: [+1.70s] DEBUG: Got signal 10 from process 336
machine # [70954.012339] machine display-manager[314]: [+1.70s] DEBUG: XServer 0: Got signal from X server :0
machine # [70954.012339] machine display-manager[314]: [+1.70s] DEBUG: XServer 0: Connecting to XServer :0
machine # [70954.014658] machine display-manager[314]: [+1.71s] DEBUG: XServer 0: Error connecting to XServer :0
machine # [70954.014763] machine Xorg[336]: (II) Server terminated successfully (0). Closing log file.
machine # [70954.015782] machine display-manager[314]: [+1.71s] DEBUG: Process 336 exited with return value 0
machine # [70954.015808] machine display-manager[314]: [+1.71s] DEBUG: XServer 0: X server stopped
machine # [70954.015808] machine display-manager[314]: [+1.71s] DEBUG: XServer 0: Removing X server authority /var/run/lightdm/root/:0
machine # [70954.015866] machine display-manager[314]: [+1.71s] DEBUG: Seat seat0: Display server stopped
machine # [70954.015866] machine display-manager[314]: [+1.71s] DEBUG: Seat seat0: Stopping session
machine # [70954.015866] machine display-manager[314]: [+1.71s] DEBUG: Seat seat0: Session stopped
machine # [70954.015866] machine display-manager[314]: [+1.71s] DEBUG: Seat seat0: Stopping display server, no sessions require it
machine # [70954.015866] machine display-manager[314]: [+1.71s] DEBUG: Seat seat0: Active display server stopped, starting greeter
machine # [70954.015866] machine display-manager[314]: [+1.71s] DEBUG: Seat seat0: Creating greeter session
machine # [70954.025444] machine display-manager[314]: [+1.72s] DEBUG: Seat seat0: Creating display server of type x
machine # [70954.025444] machine display-manager[314]: [+1.72s] DEBUG: Seat seat0: Starting local X display
machine # [70954.025444] machine display-manager[314]: [+1.72s] DEBUG: XServer 0: Logging to /var/log/lightdm/x-0.log
machine # [70954.025530] machine display-manager[314]: [+1.72s] DEBUG: XServer 0: Writing X server authority to /var/run/lightdm/root/:0
machine # [70954.025530] machine display-manager[314]: [+1.72s] DEBUG: XServer 0: Launching X Server
machine # [70954.025741] machine display-manager[314]: [+1.72s] DEBUG: Launching process 356: /nix/store/j5qg3cq7gzn50dg1d7lhw32xdff8gr6h-xserver-wrapper :0 -seat seat0 -auth /var/run/lightdm/root/:0 -nolisten tcp
machine # [70954.025785] machine display-manager[314]: [+1.72s] DEBUG: XServer 0: Waiting for ready signal from X server :0
machine # [70954.042883] machine Xorg[356]: X.Org X Server 1.21.1.24
machine # [70954.042883] machine Xorg[356]: X Protocol Version 11, Revision 0
machine # [70954.042883] machine Xorg[356]: Current Operating System: Linux machine 6.18.59 #1-NixOS SMP PREEMPT_DYNAMIC Mon Oct 26 15:09:28 UTC 2026 x86_64
machine # [70954.042883] machine Xorg[356]: Kernel command line: init=/nix/store/0yl6813lj0h8nk7ci241gypdhz2jih1y-nixos-system-snens-26.05.8cad05a77aea/init nvme.noacpi=1 zfs.zfs_arc_max=10737418240 consoleblank=120 i915.fastboot=1 mem_sleep_default=deep nvme.noacpi=1 consoleblank=120 nohibernate root=fstab splash loglevel=4 lsm=landlock,yama,bpf
machine # [70954.042883] machine Xorg[356]:
machine # [70954.042883] machine Xorg[356]: Current version of pixman: 0.46.4
machine # [70954.042883] machine Xorg[356]:         Before reporting problems, check http://wiki.x.org
machine # [70954.042883] machine Xorg[356]:         to make sure that you have the latest version.
machine # [70954.042883] machine Xorg[356]: Markers: (--) probed, (**) from config file, (==) default setting,
machine # [70954.042883] machine Xorg[356]:         (++) from command line, (!!) notice, (II) informational,
machine # [70954.042883] machine Xorg[356]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
machine # [70954.042883] machine Xorg[356]: (++) Log file: "/var/log/X.0.log", Time: Mon Nov  2 22:54:50 2026
machine # [70954.043060] machine Xorg[356]: (++) Using config file: "/nix/store/n5h640dz7wrxif3aipnby67ckbl9nlvv-xserver.conf"
machine # [70954.043060] machine Xorg[356]: (==) Using config directory: "/etc/X11/xorg.conf.d"
machine # [70954.043060] machine Xorg[356]: (==) Using system config directory "/nix/store/6b3g7991mk805cs4vpr3d7w6c969l60n-xorg-server-21.1.24/share/X11/xorg.conf.d"
machine # [70954.043094] machine Xorg[356]: (==) ServerLayout "Layout[all]"
machine # [70954.043104] machine Xorg[356]: (**) |-->Screen "Screen-dummy[0]" (0)
machine # [70954.043104] machine Xorg[356]: (**) |   |-->Monitor "<default monitor>"
machine # [70954.043219] machine Xorg[356]: (**) |   |-->Device "Device-dummy[0]"
machine # [70954.043230] machine Xorg[356]: (==) No monitor specified for screen "Screen-dummy[0]".
machine # [70954.043230] machine Xorg[356]:         Using a default monitor configuration.
machine # [70954.043247] machine Xorg[356]: (**) Option "DontZap" "on"
machine # [70954.043258] machine Xorg[356]: (**) Option "AllowMouseOpenFail" "on"
machine # [70954.043267] machine Xorg[356]: (**) Allowing byte-swapped clients
machine # [70954.043267] machine Xorg[356]: (==) Automatically adding devices
machine # [70954.043285] machine Xorg[356]: (==) Automatically enabling devices
machine # [70954.043285] machine Xorg[356]: (==) Automatically adding GPU devices
machine # [70954.043285] machine Xorg[356]: (==) Automatically binding GPU devices
machine # [70954.043310] machine Xorg[356]: (==) Max clients allowed: 256, resource mask: 0x1fffff
machine # [70954.043323] machine Xorg[356]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/misc" does not exist.
machine # [70954.043342] machine Xorg[356]:         Entry deleted from font path.
machine # [70954.043342] machine Xorg[356]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/TTF" does not exist.
machine # [70954.043342] machine Xorg[356]:         Entry deleted from font path.
machine # [70954.043369] machine Xorg[356]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/OTF" does not exist.
machine # [70954.043369] machine Xorg[356]:         Entry deleted from font path.
machine # [70954.043369] machine Xorg[356]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/Type1" does not exist.
machine # [70954.043369] machine Xorg[356]:         Entry deleted from font path.
machine # [70954.043403] machine Xorg[356]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/100dpi" does not exist.
machine # [70954.043403] machine Xorg[356]:         Entry deleted from font path.
machine # [70954.043403] machine Xorg[356]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/75dpi" does not exist.
machine # [70954.043403] machine Xorg[356]:         Entry deleted from font path.
machine # [70954.043403] machine Xorg[356]: (**) FontPath set to:
machine # [70954.043403] machine Xorg[356]:         /nix/store/wd3ds9bczacq76k3cvmylj8y1bp6hi8a-font-cursor-misc-1.0.4/share/fonts/X11/misc,
machine # [70954.043403] machine Xorg[356]:         /nix/store/5s1y1mjn60ikaqbzd3hgpfrhfiy1k4px-font-misc-misc-1.1.3/share/fonts/X11/misc,
machine # [70954.043403] machine Xorg[356]:         /nix/store/7v47qc3p5gn83vbdrf0v43vvj2jf0a3r-font-adobe-100dpi-1.0.4/share/fonts/X11/100dpi,
machine # [70954.043403] machine Xorg[356]:         /nix/store/6gmixxy1aiph5728w330ifvrxw3nhjpm-font-adobe-75dpi-1.0.4/share/fonts/X11/75dpi
machine # [70954.043403] machine Xorg[356]: (**) ModulePath set to "/nix/store/1ri343bqmqkflf4rqhigjxch6r5ffvws-xf86-video-dummy-0.4.1/lib/xorg/modules,/nix/store/6b3g7991mk805cs4vpr3d7w6c969l60n-xorg-server-21.1.24/lib/xorg/modules,/nix/store/8wslkim6w306ip8nxk1lljxvpk9vhx69-xf86-input-evdev-2.11.0/lib/xorg/modules,/nix/store/ilzbni2w44h7pisvhgpyiiwakbs1irwy-xf86-input-libinput-1.5.0/lib/xorg/modules"
machine # [70954.043485] machine Xorg[356]: (II) The server relies on udev to provide the list of input devices.
machine # [70954.043485] machine Xorg[356]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
machine # [70954.043485] machine Xorg[356]: (II) Module ABI versions:
machine # [70954.043485] machine Xorg[356]:         X.Org ANSI C Emulation: 0.4
machine # [70954.043485] machine Xorg[356]:         X.Org Video Driver: 25.2
machine # [70954.043485] machine Xorg[356]:         X.Org XInput driver : 24.4
machine # [70954.043485] machine Xorg[356]:         X.Org Server Extension : 10.0
machine # [70954.043709] machine Xorg[356]: (EE) systemd-logind: failed to get session: PID 356 does not belong to any known session
machine # [70954.044591] machine Xorg[356]: (II) xfree86: Adding drm device (/dev/dri/card1)
machine # [70954.044591] machine Xorg[356]: (II) Platform probe for /sys/devices/pci0000:00/0000:00:02.0/drm/card1
machine # [70954.045495] machine Xorg[356]: (--) PCI:*(0@0:2:0) 8086:9a49:f111:0001 rev 1, Mem @ 0x605c000000/16777216, 0x4000000000/268435456, I/O @ 0x00003000/64, BIOS @ 0x????????/131072
machine # [70954.045509] machine Xorg[356]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
machine # [70954.045526] machine Xorg[356]: (II) "glx" will be loaded by default.
machine # [70954.045564] machine Xorg[356]: (II) LoadModule: "glx"
machine # [70954.045652] machine Xorg[356]: (II) Loading /nix/store/6b3g7991mk805cs4vpr3d7w6c969l60n-xorg-server-21.1.24/lib/xorg/modules/extensions/libglx.so
machine # [70954.046531] machine Xorg[356]: (II) Module glx: vendor="X.Org Foundation"
machine # [70954.046531] machine Xorg[356]:         compiled for 1.21.1.24, module version = 1.0.0
machine # [70954.046531] machine Xorg[356]:         ABI class: X.Org Server Extension, version 10.0
machine # [70954.046570] machine Xorg[356]: (II) LoadModule: "dummy"
machine # [70954.046585] machine Xorg[356]: (II) Loading /nix/store/1ri343bqmqkflf4rqhigjxch6r5ffvws-xf86-video-dummy-0.4.1/lib/xorg/modules/drivers/dummy_drv.so
machine # [70954.046641] machine Xorg[356]: (II) Module dummy: vendor="X.Org Foundation"
machine # [70954.046658] machine Xorg[356]:         compiled for 1.21.1.24, module version = 0.4.1
machine # [70954.046668] machine Xorg[356]:         Module class: X.Org Video Driver
machine # [70954.046668] machine Xorg[356]:         ABI class: X.Org Video Driver, version 25.2
machine # [70954.046686] machine Xorg[356]: (II) DUMMY: Driver for Dummy chipsets: dummy
machine # [70954.046686] machine Xorg[356]: (WW) Falling back to old probe method for dummy
machine # [70954.046717] machine Xorg[356]: (WW) VGA arbiter: cannot open kernel arbiter, no multi-card support
machine # [70954.046717] machine Xorg[356]: (II) DUMMY(0): Chipset is a DUMMY
machine # [70954.046736] machine Xorg[356]: (==) DUMMY(0): Depth 24, (--) framebuffer bpp 32
machine # [70954.046736] machine Xorg[356]: (==) DUMMY(0): RGB weight 888
machine # [70954.046736] machine Xorg[356]: (==) DUMMY(0): Default visual is TrueColor
machine # [70954.046736] machine Xorg[356]: (==) DUMMY(0): Using gamma correction (1.0, 1.0, 1.0)
machine # [70954.046769] machine Xorg[356]: (DB) xf86MergeOutputClassOptions unsupported bus type 0
machine # [70954.046769] machine Xorg[356]: (--) DUMMY(0): VideoRAM: 4096 kByte
machine # [70954.046769] machine Xorg[356]: (--) DUMMY(0): Max Clock: 300000 kHz
machine # [70954.046769] machine Xorg[356]: (II) DUMMY(0): <default monitor>: Using default hsync range of 31.50-48.00 kHz
machine # [70954.046769] machine Xorg[356]: (II) DUMMY(0): <default monitor>: Using default vrefresh range of 50.00-70.00 Hz
machine # [70954.046810] machine Xorg[356]: (II) DUMMY(0): <default monitor>: Using default maximum pixel clock of 65.00 MHz
machine # [70954.046810] machine Xorg[356]: (II) DUMMY(0): Clock range:  11.00 to 300.00 MHz
machine # [70954.046810] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x350" (vrefresh out of range)
machine # [70954.046810] machine Xorg[356]: (II) DUMMY(0): Not using default mode "320x175" (vrefresh out of range)
machine # [70954.046810] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x400" (vrefresh out of range)
machine # [70954.046810] machine Xorg[356]: (II) DUMMY(0): Not using default mode "320x200" (vrefresh out of range)
machine # [70954.046810] machine Xorg[356]: (II) DUMMY(0): Not using default mode "720x400" (vrefresh out of range)
machine # [70954.046869] machine Xorg[356]: (II) DUMMY(0): Not using default mode "360x200" (vrefresh out of range)
machine # [70954.046869] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x480" (vrefresh out of range)
machine # [70954.046869] machine Xorg[356]: (II) DUMMY(0): Not using default mode "320x240" (vrefresh out of range)
machine # [70954.046869] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x480" (vrefresh out of range)
machine # [70954.046869] machine Xorg[356]: (II) DUMMY(0): Not using default mode "320x240" (vrefresh out of range)
machine # [70954.046869] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x480" (vrefresh out of range)
machine # [70954.046869] machine Xorg[356]: (II) DUMMY(0): Not using default mode "320x240" (vrefresh out of range)
machine # [70954.046869] machine Xorg[356]: (II) DUMMY(0): Not using default mode "800x600" (vrefresh out of range)
machine # [70954.046869] machine Xorg[356]: (II) DUMMY(0): Not using default mode "400x300" (vrefresh out of range)
machine # [70954.046869] machine Xorg[356]: (II) DUMMY(0): Not using default mode "800x600" (vrefresh out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "400x300" (vrefresh out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "400x300" (hsync out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1024x768i" (vrefresh out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "512x384i" (vrefresh out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "512x384" (hsync out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "512x384" (hsync out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "512x384" (hsync out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1152x864" (hsync out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "576x432" (hsync out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1280x960" (insufficient memory for mode)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x480" (hsync out of range)
machine # [70954.046959] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1280x960" (insufficient memory for mode)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x480" (hsync out of range)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1280x1024" (insufficient memory for mode)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x512" (hsync out of range)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1280x1024" (insufficient memory for mode)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x512" (hsync out of range)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1280x1024" (insufficient memory for mode)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x512" (hsync out of range)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70954.047099] machine Xorg[356]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1792x1344" (insufficient memory for mode)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "896x672" (hsync out of range)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1792x1344" (insufficient memory for mode)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "896x672" (hsync out of range)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1856x1392" (insufficient memory for mode)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "928x696" (hsync out of range)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1856x1392" (insufficient memory for mode)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "928x696" (hsync out of range)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1920x1440" (insufficient memory for mode)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "960x720" (hsync out of range)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1920x1440" (insufficient memory for mode)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "960x720" (hsync out of range)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "832x624" (hsync out of range)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "416x312" (hsync out of range)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1400x1050" (insufficient memory for mode)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "700x525" (hsync out of range)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1400x1050" (insufficient memory for mode)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "700x525" (hsync out of range)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1920x1440" (insufficient memory for mode)
machine # [70954.047227] machine Xorg[356]: (II) DUMMY(0): Not using default mode "960x720" (hsync out of range)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2048x1536" (insufficient memory for mode)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2048x1536" (insufficient memory for mode)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2048x1536" (insufficient memory for mode)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x360" (hsync out of range)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "320x180" (bad mode clock/interlace/doublescan)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x360" (hsync out of range)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "320x180" (bad mode clock/interlace/doublescan)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "720x405" (hsync out of range)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "360x202" (bad mode clock/interlace/doublescan)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "720x405" (hsync out of range)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "360x202" (hsync out of range)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "864x486" (hsync out of range)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "432x243" (hsync out of range)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "864x486" (hsync out of range)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "432x243" (hsync out of range)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "960x540" (monitor doesn't support reduced blanking)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1024x576" (monitor doesn't support reduced blanking)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1280x720" (monitor doesn't support reduced blanking)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1280x720" (mode clock too high)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1368x768" (insufficient memory for mode)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1368x768" (insufficient memory for mode)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1600x900" (insufficient memory for mode)
machine # [70954.047415] machine Xorg[356]: (II) DUMMY(0): Not using default mode "800x450" (hsync out of range)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1600x900" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "800x450" (hsync out of range)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1920x1080" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "960x540" (hsync out of range)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1920x1080" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "960x540" (hsync out of range)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2048x1152" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1024x576" (hsync out of range)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2048x1152" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1024x576" (hsync out of range)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2560x1440" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1280x720" (hsync out of range)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2560x1440" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1280x720" (hsync out of range)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2880x1620" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1440x810" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2880x1620" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1440x810" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "3200x1800" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1600x900" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "3200x1800" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1600x900" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "3840x2160" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1920x1080" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "3840x2160" (insufficient memory for mode)
machine # [70954.047630] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1920x1080" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "4096x2304" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2048x1152" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "4096x2304" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2048x1152" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "5120x2880" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2560x1440" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "5120x2880" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2560x1440" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "7680x4320" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "3840x2160" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "7680x4320" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "3840x2160" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "15360x8640" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "7680x4320" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "15360x8640" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "7680x4320" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1280x800" (hsync out of range)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x400" (hsync out of range)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1280x800" (hsync out of range)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x400" (hsync out of range)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1400x900" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "700x450" (hsync out of range)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1400x900" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "700x450" (hsync out of range)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1680x1050" (insufficient memory for mode)
machine # [70954.047845] machine Xorg[356]: (II) DUMMY(0): Not using default mode "840x525" (hsync out of range)
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1680x1050" (insufficient memory for mode)
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Not using default mode "840x525" (hsync out of range)
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1920x1200" (insufficient memory for mode)
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Not using default mode "960x600" (hsync out of range)
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1920x1200" (insufficient memory for mode)
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Not using default mode "960x600" (hsync out of range)
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2560x1600" (insufficient memory for mode)
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1280x800" (hsync out of range)
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Not using default mode "2560x1600" (insufficient memory for mode)
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Not using default mode "1280x800" (hsync out of range)
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Virtual size is 1024x768 (pitch 1024)
machine # [70954.048068] machine Xorg[356]: (**) DUMMY(0): *Default mode "1024x768": 65.0 MHz, 48.4 kHz, 60.0 Hz
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Modeline "1024x768"x60.0   65.00  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.4 kHz zd)
machine # [70954.048068] machine Xorg[356]: (**) DUMMY(0):  Default mode "1024x576": 46.5 MHz, 35.9 kHz, 59.9 Hz
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Modeline "1024x576"x59.9   46.50  1024 1064 1160 1296  576 579 584 599 -hsync +vsync (35.9 kHz d)
machine # [70954.048068] machine Xorg[356]: (**) DUMMY(0):  Default mode "960x540": 40.8 MHz, 33.5 kHz, 59.6 Hz
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Modeline "960x540"x59.6   40.75  960 992 1088 1216  540 543 548 562 -hsync +vsync (33.5 kHz d)
machine # [70954.048068] machine Xorg[356]: (**) DUMMY(0):  Default mode "800x600": 40.0 MHz, 37.9 kHz, 60.3 Hz
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Modeline "800x600"x60.3   40.00  800 840 968 1056  600 601 605 628 +hsync +vsync (37.9 kHz d)
machine # [70954.048068] machine Xorg[356]: (**) DUMMY(0):  Default mode "800x600": 36.0 MHz, 35.2 kHz, 56.2 Hz
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Modeline "800x600"x56.2   36.00  800 824 896 1024  600 601 603 625 +hsync +vsync (35.2 kHz d)
machine # [70954.048068] machine Xorg[356]: (**) DUMMY(0):  Default mode "640x480": 25.2 MHz, 31.5 kHz, 59.9 Hz
machine # [70954.048068] machine Xorg[356]: (II) DUMMY(0): Modeline "640x480"x59.9   25.18  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz d)
machine # [70954.048068] machine Xorg[356]: (**) DUMMY(0):  Default mode "684x384": 42.6 MHz, 47.8 kHz, 59.9 Hz (D)
machine # [70954.048273] machine Xorg[356]: (II) DUMMY(0): Modeline "684x384"x59.9   42.62  684 720 788 892  384 385 390 399 doublescan -hsync +vsync (47.8 kHz d)
machine # [70954.048273] machine Xorg[356]: (**) DUMMY(0):  Default mode "640x360": 37.2 MHz, 44.8 kHz, 59.9 Hz (D)
machine # [70954.048273] machine Xorg[356]: (II) DUMMY(0): Modeline "640x360"x59.9   37.25  640 672 736 832  360 361 364 374 doublescan -hsync +vsync (44.8 kHz d)
machine # [70954.048273] machine Xorg[356]: (**) DUMMY(0):  Default mode "512x384": 32.5 MHz, 48.4 kHz, 60.0 Hz (D)
machine # [70954.048273] machine Xorg[356]: (II) DUMMY(0): Modeline "512x384"x60.0   32.50  512 524 592 672  384 385 388 403 doublescan -hsync -vsync (48.4 kHz d)
machine # [70954.048273] machine Xorg[356]: (**) DUMMY(0):  Default mode "512x288": 23.2 MHz, 35.9 kHz, 60.0 Hz (D)
machine # [70954.048273] machine Xorg[356]: (II) DUMMY(0): Modeline "512x288"x60.0   23.25  512 532 580 648  288 289 292 299 doublescan -hsync +vsync (35.9 kHz d)
machine # [70954.048273] machine Xorg[356]: (**) DUMMY(0):  Default mode "512x288": 21.0 MHz, 35.5 kHz, 59.9 Hz (D)
machine # [70954.048273] machine Xorg[356]: (II) DUMMY(0): Modeline "512x288"x59.9   21.00  512 536 552 592  288 289 292 296 doublescan +hsync -vsync (35.5 kHz d)
machine # [70954.048273] machine Xorg[356]: (**) DUMMY(0):  Default mode "480x270": 18.6 MHz, 33.3 kHz, 59.8 Hz (D)
machine # [70954.048273] machine Xorg[356]: (II) DUMMY(0): Modeline "480x270"x59.8   18.62  480 504 520 560  270 271 274 278 doublescan +hsync -vsync (33.3 kHz d)
machine # [70954.048273] machine Xorg[356]: (**) DUMMY(0):  Default mode "480x270": 20.4 MHz, 33.5 kHz, 59.6 Hz (D)
machine # [70954.048273] machine Xorg[356]: (II) DUMMY(0): Modeline "480x270"x59.6   20.38  480 496 544 608  270 271 274 281 doublescan -hsync +vsync (33.5 kHz d)
machine # [70954.048273] machine Xorg[356]: (**) DUMMY(0):  Default mode "400x300": 20.0 MHz, 37.9 kHz, 60.3 Hz (D)
machine # [70954.048273] machine Xorg[356]: (II) DUMMY(0): Modeline "400x300"x60.3   20.00  400 420 484 528  300 300 302 314 doublescan +hsync +vsync (37.9 kHz d)
machine # [70954.048273] machine Xorg[356]: (**) DUMMY(0):  Default mode "400x300": 18.0 MHz, 35.2 kHz, 56.3 Hz (D)
machine # [70954.048273] machine Xorg[356]: (II) DUMMY(0): Modeline "400x300"x56.3   18.00  400 412 448 512  300 300 301 312 doublescan +hsync +vsync (35.2 kHz d)
machine # [70954.048273] machine Xorg[356]: (**) DUMMY(0):  Default mode "320x240": 12.6 MHz, 31.5 kHz, 60.1 Hz (D)
machine # [70954.048273] machine Xorg[356]: (II) DUMMY(0): Modeline "320x240"x60.1   12.59  320 328 376 400  240 245 246 262 doublescan -hsync -vsync (31.5 kHz d)
machine # [70954.048273] machine Xorg[356]: (==) DUMMY(0): DPI set to (96, 96)
machine # [70954.048273] machine Xorg[356]: (II) Loading sub module "fb"
machine # [70954.048273] machine Xorg[356]: (II) LoadModule: "fb"
machine # [70954.048273] machine Xorg[356]: (II) Module "fb" already built-in
machine # [70954.048273] machine Xorg[356]: (II) Loading sub module "ramdac"
machine # [70954.048273] machine Xorg[356]: (II) LoadModule: "ramdac"
machine # [70954.048273] machine Xorg[356]: (II) Module "ramdac" already built-in
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY0 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY0 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x555555865190) and output DUMMY0 (0x555555865c60)
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY1 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x555555866080) and output DUMMY1 (0x555555866b50)
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY2 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x555555866f90) and output DUMMY2 (0x555555867a60)
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY3 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x555555867e80) and output DUMMY3 (0x555555868980)
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY4 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x555555868dd0) and output DUMMY4 (0x5555558698a0)
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY5 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x555555869cc0) and output DUMMY5 (0x55555586a7d0)
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY6 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x55555586ac30) and output DUMMY6 (0x55555586b700)
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY7 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x55555586bb20) and output DUMMY7 (0x55555586c640)
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY8 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x55555586cab0) and output DUMMY8 (0x55555586d580)
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY9 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x55555586d9a0) and output DUMMY9 (0x55555586e4d0)
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY10 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x55555586e950) and output DUMMY10 (0x55555586f420)
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY11 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x55555586f840) and output DUMMY11 (0x555555870380)
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY12 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x555555870810) and output DUMMY12 (0x5555558712e0)
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY13 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x555555871700) and output DUMMY13 (0x555555872250)
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Output DUMMY14 has no monitor section
machine # [70954.048490] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x5555558726f0) and output DUMMY14 (0x5555558731c0)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Output DUMMY15 has no monitor section
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Created crtc (0x5555558735e0) and output DUMMY15 (0x555555874140)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Not using default mode "684x384" (doublescan mode not supported)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Not using default mode "640x360" (doublescan mode not supported)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Not using default mode "512x384" (doublescan mode not supported)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Not using default mode "512x288" (doublescan mode not supported)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Not using default mode "512x288" (doublescan mode not supported)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Not using default mode "480x270" (doublescan mode not supported)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Not using default mode "480x270" (doublescan mode not supported)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Not using default mode "400x300" (doublescan mode not supported)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Not using default mode "400x300" (doublescan mode not supported)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Not using default mode "320x240" (doublescan mode not supported)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Printing probed modes for output DUMMY0
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Modeline "1024x768"x60.0   65.00  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.4 kHz UzdP)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Modeline "1024x576"x59.9   46.50  1024 1064 1160 1296  576 579 584 599 -hsync +vsync (35.9 kHz d)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Modeline "960x540"x59.6   40.75  960 992 1088 1216  540 543 548 562 -hsync +vsync (33.5 kHz d)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Modeline "800x600"x60.3   40.00  800 840 968 1056  600 601 605 628 +hsync +vsync (37.9 kHz d)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Modeline "800x600"x56.2   36.00  800 824 896 1024  600 601 603 625 +hsync +vsync (35.2 kHz d)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): Modeline "640x480"x59.9   25.18  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz d)
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY1
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY2
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY3
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY4
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY5
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY6
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY7
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY8
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY9
machine # [70954.048762] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY10
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY11
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY12
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY13
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY14
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): EDID for output DUMMY15
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY0 connected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY1 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY2 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY3 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY4 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY5 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY6 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY7 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY8 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY9 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY10 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY11 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY12 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY13 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY14 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY15 disconnected
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Using user preference for initial modes
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Output DUMMY0 using initial mode 1024x768 +0+0
machine # [70954.049009] machine Xorg[356]: (II) DUMMY(0): Using 256 scanlines of offscreen memory
machine # [70954.049009] machine Xorg[356]: (==) DUMMY(0): Backing store enabled
machine # [70954.049009] machine Xorg[356]: (==) DUMMY(0): Silken mouse enabled
machine # [70954.049009] machine Xorg[356]: (II) Initializing extension Generic Event Extension
machine # [70954.049009] machine Xorg[356]: (II) Initializing extension SHAPE
machine # [70954.049009] machine Xorg[356]: (II) Initializing extension MIT-SHM
machine # [70954.049009] machine Xorg[356]: (II) Initializing extension XInputExtension
machine # [70954.049009] machine Xorg[356]: (II) Initializing extension XTEST
machine # [70954.049289] machine Xorg[356]: (II) Initializing extension BIG-REQUESTS
machine # [70954.049289] machine Xorg[356]: (II) Initializing extension SYNC
machine # [70954.049289] machine Xorg[356]: (II) Initializing extension XKEYBOARD
machine # [70954.049289] machine Xorg[356]: (II) Initializing extension XC-MISC
machine # [70954.049289] machine Xorg[356]: (II) Initializing extension SECURITY
machine # [70954.049337] machine Xorg[356]: (II) Initializing extension XFIXES
machine # [70954.049390] machine Xorg[356]: (II) Initializing extension RENDER
machine # [70954.049446] machine Xorg[356]: (II) Initializing extension RANDR
machine # [70954.049546] machine Xorg[356]: (II) Initializing extension COMPOSITE
machine # [70954.049601] machine Xorg[356]: (II) Initializing extension DAMAGE
machine # [70954.049655] machine Xorg[356]: (II) Initializing extension MIT-SCREEN-SAVER
machine # [70954.049707] machine Xorg[356]: (II) Initializing extension DOUBLE-BUFFER
machine # [70954.049761] machine Xorg[356]: (II) Initializing extension RECORD
machine # [70954.049815] machine Xorg[356]: (II) Initializing extension DPMS
machine # [70954.049825] machine Xorg[356]: (II) Initializing extension Present
machine # [70954.049878] machine Xorg[356]: (II) Initializing extension DRI3
machine # [70954.049888] machine Xorg[356]: (II) Initializing extension X-Resource
machine # [70954.049936] machine Xorg[356]: (II) Initializing extension XVideo
machine # [70954.049989] machine Xorg[356]: (II) Initializing extension XVideo-MotionCompensation
machine # [70954.049999] machine Xorg[356]: (II) Initializing extension GLX
machine # [70954.050060] machine Xorg[356]: (II) AIGLX: Screen 0 is not DRI2 capable
machine # [70954.050707] machine Xorg[356]: (II) IGLX: Loaded and initialized swrast
machine # [70954.050707] machine Xorg[356]: (II) GLX: Initialized DRISWRAST GL provider for screen 0
machine # [70954.050707] machine Xorg[356]: (II) Initializing extension XFree86-VidModeExtension
machine # [70954.050770] machine Xorg[356]: (II) Initializing extension XFree86-DGA
machine # [70954.050824] machine Xorg[356]: (II) Initializing extension XFree86-DRI
machine # [70954.050834] machine Xorg[356]: (II) Initializing extension DRI2
machine # [70954.050886] machine Xorg[356]: (II) DUMMY(0): Setting screen physical size to 270 x 203
machine # [70954.067924] machine Xorg[370]: The XKEYBOARD keymap compiler (xkbcomp) reports:
machine # [70954.067924] machine Xorg[370]: > Warning:          Multiple symbols for level 1/group 1 on key <FK23>
machine # [70954.067924] machine Xorg[370]: >                   Using F23, ignoring XF86TouchpadOff
machine # [70954.067924] machine Xorg[370]: > Warning:          Symbol map for key <FK23> redefined
machine # [70954.067924] machine Xorg[370]: >                   Using last definition for conflicting fields
machine # [70954.067924] machine Xorg[370]: > Warning:          Symbol map for key <FK24> redefined
machine # [70954.067924] machine Xorg[370]: >                   Using last definition for conflicting fields
machine # [70954.068231] machine Xorg[370]: > Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOn
machine # [70954.068231] machine Xorg[370]: > Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOff
machine # [70954.068231] machine Xorg[370]: > Warning:          Could not resolve keysym XF86ActionOnSelection
machine # [70954.068231] machine Xorg[370]: > Warning:          Could not resolve keysym XF86ContextualInsert
machine # [70954.068231] machine Xorg[370]: > Warning:          Could not resolve keysym XF86ContextualQuery
machine # [70954.068728] machine Xorg[370]: Errors from xkbcomp are not fatal to the X server
machine # [70954.085939] machine Xorg[356]: (II) config/udev: Adding drm device (/dev/dri/card1)
machine # [70954.085985] machine Xorg[356]: (II) xfree86: Adding drm device (/dev/dri/card1)
machine # [70954.085998] machine Xorg[356]: (II) Platform probe for /sys/devices/pci0000:00/0000:00:02.0/drm/card1
machine # [70954.091497] machine display-manager[314]: [+1.78s] DEBUG: Got signal 10 from process 356
machine # [70954.091534] machine display-manager[314]: [+1.78s] DEBUG: XServer 0: Got signal from X server :0
machine # [70954.091534] machine display-manager[314]: [+1.78s] DEBUG: XServer 0: Connecting to XServer :0
machine # [70954.092133] machine display-manager[314]: [+1.78s] DEBUG: Seat seat0: Display server ready, starting session authentication
machine # [70954.092180] machine display-manager[314]: [+1.78s] DEBUG: Session: Not setting XDG_VTNR
machine # [70954.092347] machine display-manager[314]: [+1.78s] DEBUG: Session pid=373: Started with service 'lightdm-greeter', username 'lightdm'
machine # [70954.100273] machine accounts-daemon[296]: Unable to open /etc/tcb: No such file or directory
machine # [70954.100728] machine accounts-daemon[296]: couldn't list homed users: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Could not activate remote peer 'org.freedesktop.home1': activation request failed: unknown unit
machine # [70954.101021] machine display-manager[314]: [+1.79s] DEBUG: Session pid=373: Authentication complete with return value 0: Success
machine # [70954.101050] machine display-manager[314]: [+1.79s] DEBUG: Seat seat0: Session authenticated, running command
machine # [70954.101050] machine display-manager[314]: [+1.79s] DEBUG: Session pid=373: Not setting XDG_VTNR
machine # [70954.101050] machine display-manager[314]: [+1.79s] DEBUG: Session pid=373: Running command /nix/store/9mihgf5b4ff9d8w8yr6ncqcm4al854vp-lightdm-gtk-greeter-2.0.9/bin/lightdm-gtk-greeter
machine # [70954.101120] machine display-manager[314]: [+1.79s] DEBUG: Creating shared data directory /var/lib/lightdm-data/lightdm
machine # [70954.101208] machine display-manager[314]: [+1.79s] DEBUG: Session pid=373: Logging to /var/log/lightdm/seat0-greeter.log
machine # [70954.111858] machine systemd-logind[297]: New session 'c1' of user 'lightdm' with class 'greeter' and type 'x11'.
machine # [70954.112342] machine systemd[1]: Created slice Slice /user/78.
machine # [70954.112718] machine systemd[1]: Starting User Runtime Directory /run/user/78...
machine # [70954.142225] machine systemd[1]: Finished User Runtime Directory /run/user/78.
machine # [70954.143180] machine systemd[1]: Starting User Manager for UID 78...
machine # [70954.160454] machine (systemd)[380]: pam_unix(systemd-user:account): helper binary execve failed: No such file or directory
machine # [70954.160799] machine (systemd)[379]: PAM PAM failed: Authentication service cannot retrieve authentication info
machine # [70954.161137] machine (systemd)[379]: user@78.service: Failed to set up PAM session: Operation not permitted
machine # [70954.161161] machine (systemd)[379]: user@78.service: Failed at step PAM spawning /nix/store/6qqq5prql4952z0wfm5ymjfr7cx4ab7z-systemd-262/lib/systemd/systemd: Operation not permitted
machine # [70954.161673] machine systemd[1]: user@78.service: Main process exited, code=exited, status=224/PAM
machine # [70954.161683] machine systemd[1]: user@78.service: Failed to read pids.max for control group /user.slice/user-78.slice/user@78.service, ignoring: No data available
machine # [70954.161717] machine systemd[1]: user@78.service: Failed to read pids.max for control group /user.slice/user-78.slice/user@78.service, ignoring: No data available
machine # [70954.161735] machine systemd[1]: user@78.service: Failed with result 'exit-code'.
machine # [70954.161854] machine systemd[1]: Failed to start User Manager for UID 78.
machine # [70954.162695] machine systemd[1]: Started Session c1 of User lightdm.
machine # [70954.163138] machine display-manager[314]: [+1.85s] DEBUG: Activating login1 session c1
machine # [70954.163356] machine display-manager[314]: [+1.85s] DEBUG: Seat seat0 changes active session to c1
machine # [70954.163395] machine display-manager[314]: [+1.85s] DEBUG: Session c1 is already active
machine # [70954.216863] machine display-manager[314]: [+1.91s] DEBUG: Greeter connected version=1.33.1 api=1 resettable=false
machine # [70954.316178] machine display-manager[314]: [+2.01s] DEBUG: Greeter start authentication
machine # [70954.316978] machine display-manager[314]: [+2.01s] DEBUG: Session: Not setting XDG_VTNR
machine # [70954.317289] machine display-manager[314]: [+2.01s] DEBUG: Session pid=402: Started with service 'lightdm', username '(null)'
machine # [70954.319251] machine display-manager[314]: [+2.01s] DEBUG: Session pid=402: Got 1 message(s) from PAM
machine # [70954.319273] machine display-manager[314]: [+2.01s] DEBUG: Prompt greeter with 1 message(s)





[31.06s] !!! Test "type through the viewer" failed with error: "Command '['/nix/store/4l2ilz3n3n0lzbdx0hb4ymrf02jyvf51-xdotool-4.20260303.1/bin/xdotool', 'search', '--sync', '--onlyvisible', '--name', 'machine \\(nspawn\\)']' timed out after 30 seconds"
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Multiple symbols for level 1/group 1 on key <FK23>
>                   Using F23, ignoring XF86TouchpadOff
> Warning:          Symbol map for key <FK23> redefined
>                   Using last definition for conflicting fields
> Warning:          Symbol map for key <FK24> redefined
>                   Using last definition for conflicting fields
> Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOn
> Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOff
> Warning:          Could not resolve keysym XF86ActionOnSelection
> Warning:          Could not resolve keysym XF86ContextualInsert
> Warning:          Could not resolve keysym XF86ContextualQuery
Errors from xkbcomp are not fatal to the X server
[31.07s] cleanup
[46.07s] machine: VNC worker did not stop within 15 seconds
[46.07s] kill NspawnMachine (pid 50)
[46.11s] (finished: cleanup, in 15.03 seconds)
[46.11s] cleanup
[46.11s] (finished: cleanup, in 0.00 seconds)
Traceback (most recent call last):
  File "/nix/store/r051w386y71s49499knnvvwi18x8a74c-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/r051w386y71s49499knnvvwi18x8a74c-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/__init__.py", line 195, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/r051w386y71s49499knnvvwi18x8a74c-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py", line 466, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/r051w386y71s49499knnvvwi18x8a74c-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py", line 424, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 86, in <module>
  File "<string>", line 24, in wait_for_viewer
  File "<string>", line 10, in xdotool
  File "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/subprocess.py", line 473, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/subprocess.py", line 557, in run
    stdout, stderr = process.communicate(input, timeout=timeout)
                     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/subprocess.py", line 1221, in communicate
    stdout, stderr = self._communicate(input, endtime, timeout)
                     ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/subprocess.py", line 2154, in _communicate
    self._check_timeout(endtime, orig_timeout, stdout, stderr)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/subprocess.py", line 1268, in _check_timeout
    raise TimeoutExpired(
    ...<2 lines>...
            stderr=b''.join(stderr_seq) if stderr_seq else None)
subprocess.TimeoutExpired: Command '['/nix/store/4l2ilz3n3n0lzbdx0hb4ymrf02jyvf51-xdotool-4.20260303.1/bin/xdotool', 'search', '--sync', '--onlyvisible', '--name', 'machine \\(nspawn\\)']' timed out after 30 seconds
Container machine terminated by signal KILL.
error: builder for '/nix/store/yr1hn62rlqd68hnwi4j52d27k8qnvy45-container-test-run-nspawn-interactive.drv' failed with exit code 1
```
Logs of successful run
```
All checks passed!
building '/nix/store/yr1hn62rlqd68hnwi4j52d27k8qnvy45-container-test-run-nspawn-interactive.drv'...
[0.00s] Machine state will be reset. To keep it, pass --keep-machine-state
[0.00s] start all VLans
[0.00s] (finished: start all VLans, in 0.00 seconds)
Initializing machine ID from random generator.
[0.02s] Test will time out and terminate in 3600.0 seconds
[0.02s] run the VM test script
additionally exposed symbols:
    machine,
    ,
    start_all, test_script, machines, machines_qemu, machines_nspawn, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, BaseMachine, QemuMachine, NspawnMachine, t, debug, dump_machine_ssh
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Multiple symbols for level 1/group 1 on key <FK23>
>                   Using F23, ignoring XF86TouchpadOff
> Warning:          Symbol map for key <FK23> redefined
>                   Using last definition for conflicting fields
> Warning:          Symbol map for key <FK24> redefined
>                   Using last definition for conflicting fields
> Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOn
> Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOff
> Warning:          Could not resolve keysym XF86ActionOnSelection
> Warning:          Could not resolve keysym XF86ContextualInsert
> Warning:          Could not resolve keysym XF86ContextualQuery
Errors from xkbcomp are not fatal to the X server
[1.03s] start all VLans
[1.03s] (finished: start all VLans, in 0.00 seconds)
[1.03s] machine: deleting machine state directory /build/vm-state-machine
[1.03s] machine: if you want to keep the machine state, pass --keep-machine-state
[1.03s] machine: systemd-nspawn running (pid 50)
[1.03s] machine: Waiting for journal at /build/vm-state-machine/var/log/journal...
[1.03s] machine: waiting for the X11 server
[1.03s] subtest: type through the viewer
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Multiple symbols for level 1/group 1 on key <FK23>
>                   Using F23, ignoring XF86TouchpadOff
> Warning:          Symbol map for key <FK23> redefined
>                   Using last definition for conflicting fields
> Warning:          Symbol map for key <FK24> redefined
>                   Using last definition for conflicting fields
> Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOn
> Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOff
> Warning:          Could not resolve keysym XF86ActionOnSelection
> Warning:          Could not resolve keysym XF86ContextualInsert
> Warning:          Could not resolve keysym XF86ContextualQuery
Errors from xkbcomp are not fatal to the X server
Note: in a future version of systemd-nspawn the default set of permitted socket address families will be restricted to AF_INET, AF_INET6 and AF_UNIX. Use --restrict-address-families= to configure the set of permitted socket address families, or set RestrictAddressFamilies= in a .nspawn file.
░ Spawning container machine on /build/vm-state-machine.
machine # [70804.547718] machine systemd-journald[58]: Journal started
machine # [70804.547777] machine systemd-journald[58]: Runtime Journal (/run/log/journal/02822884f76c4bef82ddd9cad3097aa3) is 8M, max 797.9M, 789.9M free.
machine # [70804.562880] machine systemd[1]: Finished Apply Kernel Variables.
machine # [70804.574552] machine systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
machine # [70804.587420] machine systemd[1]: Starting Flush Journal to Persistent Storage...
machine # [70804.588050] machine systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [70804.603448] machine systemd-journald[58]: Time spent on flushing to /var/log/journal/02822884f76c4bef82ddd9cad3097aa3 is 651us for 6 entries.
machine # [70804.603448] machine systemd-journald[58]: System Journal (/var/log/journal/02822884f76c4bef82ddd9cad3097aa3) is 512B, max 4G, 3.9G free.
machine # [70804.619797] machine systemd[1]: Finished Firewall.
machine # [70804.620037] machine systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [70804.621097] machine systemd[1]: Reached target Preparation for Local File Systems.
machine # [70804.621226] machine systemd[1]: Rule-based Manager for Device Events and Files skipped, unmet condition check ConditionPathIsReadWrite=/sys
machine # [70804.625132] machine systemd[1]: Finished Flush Journal to Persistent Storage.
machine # [70805.552009] machine systemd[1]: Mounting /run/wrappers...
machine # [70805.579312] machine systemd[1]: Mounted /run/wrappers.
machine # [70805.579811] machine systemd[1]: Reached target Local File Systems.
machine # [70805.580531] machine systemd[1]: Listening on Boot Loader Control Service Socket.
machine # [70805.581234] machine systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [70805.581265] machine systemd[1]: Update Boot Loader Random Seed skipped, unmet condition check ConditionVirtualization=!container
machine # [70805.581910] machine systemd[1]: Starting Save Transient machine-id to Disk...
machine # [70805.582394] machine systemd[1]: Starting Create System Files and Directories...
machine # [70805.598525] machine systemd-tmpfiles[162]: Cannot set file attributes for '/var/empty', value=0x00000010, mask=0x00000010, ignoring: Operation not permitted
machine # [70805.598636] machine systemd-tmpfiles[162]: fchmod() of /var/log/journal failed: Operation not permitted
machine # [70805.598760] machine systemd-tmpfiles[162]: fchmod() of /var/log/journal/02822884f76c4bef82ddd9cad3097aa3 failed: Operation not permitted
machine # [70805.598916] machine systemd-tmpfiles[162]: fchmod() of /run/log/journal failed: Operation not permitted
machine # [70805.600608] machine suid-sgid-wrappers-start[169]: chmod: changing permissions of '/run/wrappers/wrappers.9co7EoAGpj/chsh': Operation not permitted
machine # [70805.614387] machine systemd[1]: suid-sgid-wrappers.service: Main process exited, code=exited, status=1/FAILURE
machine # [70805.614436] machine systemd[1]: suid-sgid-wrappers.service: Failed to read pids.max for control group /system.slice/suid-sgid-wrappers.service, ignoring: No data available
machine # [70805.614467] machine systemd[1]: suid-sgid-wrappers.service: Failed to read pids.max for control group /system.slice/suid-sgid-wrappers.service, ignoring: No data available
machine # [70805.614486] machine systemd[1]: suid-sgid-wrappers.service: Failed with result 'exit-code'.
machine # [70805.614602] machine systemd[1]: Failed to start Create SUID/SGID Wrappers.
machine # [70805.620221] machine systemd[1]: Finished Create System Files and Directories.
machine # [70805.635409] machine systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
machine # [70805.649539] machine systemd[1]: Finished Save Transient machine-id to Disk.
machine # [70805.651300] machine systemd[1]: Starting Rebuild Journal Catalog...
machine # [70805.651948] machine systemd[1]: Starting Record System Boot/Shutdown in UTMP...
machine # [70805.668970] machine systemd[1]: Finished Record System Boot/Shutdown in UTMP.
machine # [70805.674137] machine systemd[1]: Finished Rebuild Journal Catalog.
machine # [70805.674945] machine systemd[1]: Starting Update is Completed...
machine # [70805.680450] machine systemd[1]: Finished Update is Completed.
machine # [70805.680566] machine systemd[1]: Reached target System Initialization.
machine # [70805.680615] machine systemd[1]: Discard unused filesystem blocks once a week skipped, unmet condition check ConditionVirtualization=!container
machine # [70805.680639] machine systemd[1]: Started Daily Cleanup of Temporary Directories.
machine # [70805.680658] machine systemd[1]: Reached target Timer Units.
machine # [70805.680735] machine systemd[1]: Listening on D-Bus System Message Bus Socket.
machine # [70805.681937] machine systemd[1]: Listening on Authorization Manager Agent Helper.
machine # [70805.682021] machine systemd[1]: Listening on Virtual Machine and Container Registration Service Socket.
machine # [70805.682036] machine systemd[1]: Reached target Socket Units.
machine # [70805.682062] machine systemd[1]: Reached target Basic System.
machine # [70805.682844] machine systemd[1]: Starting Import lastlog data into lastlog2 database...
machine # [70805.683532] machine systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [70805.683992] machine systemd[1]: Starting resolvconf update...
machine # [70805.695020] machine systemd[1]: Finished Import lastlog data into lastlog2 database.
machine # [70805.711714] machine systemd[1]: nscd.service: Failed to read pids.max for control group /system.slice/nscd.service, ignoring: No data available
machine # [70805.711733] machine systemd[1]: nscd.service: Deactivated successfully.
machine # [70805.711820] machine systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [70805.713339] machine systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [70805.718351] machine resolvconf-start[236]: setfacl: /run/resolvconf: Operation not supported
machine # [70805.718351] machine resolvconf-start[236]: setfacl: /run/resolvconf/keys: Operation not supported
machine # [70805.718628] machine systemd[1]: resolvconf.service: Main process exited, code=exited, status=1/FAILURE
machine # [70805.718657] machine systemd[1]: resolvconf.service: Failed to read pids.max for control group /system.slice/resolvconf.service, ignoring: No data available
machine # [70805.718679] machine systemd[1]: resolvconf.service: Failed to read pids.max for control group /system.slice/resolvconf.service, ignoring: No data available
machine # [70805.718691] machine systemd[1]: resolvconf.service: Failed with result 'exit-code'.
machine # [70805.720343] machine systemd[1]: Failed to start resolvconf update.
machine # [70805.721195] machine systemd[1]: Reached target Preparation for Network.
machine # [70805.721978] machine systemd[1]: Starting Extra networking commands....
machine # [70805.756192] machine systemd[1]: Finished Extra networking commands..
machine # [70805.756304] machine systemd[1]: Reached target Network.
machine # [70805.845262] machine nsncd[229]: Nov 02 22:52:22.701 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
machine # [70805.845230] machine systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [70805.845286] machine systemd[1]: Reached target Host and Network Name Lookups.
machine # [70805.845334] machine systemd[1]: Reached target User and Group Name Lookups.
machine # [70805.846169] machine systemd[1]: Starting Accounts Service...
machine # [70805.846913] machine systemd[1]: Starting User Login Management...
machine # [70805.847312] machine systemd[1]: Starting Permit User Sessions...
machine # [70805.859481] machine systemd[1]: Finished Permit User Sessions.
machine # [70805.860319] machine systemd[1]: Started Console Getty.
machine # [70805.860340] machine systemd[1]: Reached target Login Prompts.
machine # [70806.616796] machine systemd-logind[297]: New seat seat0.
machine # [70806.617548] machine systemd[1]: Starting D-Bus System Message Bus...
machine # [70806.617662] machine systemd[1]: Started User Login Management.
machine # [70806.618201] machine systemd[1]: Starting Display Manager...
machine # [70806.618551] machine systemd[1]: Starting linger-users.service...
machine # [70806.628706] machine systemd[1]: linger-users.service: Failed to read pids.max for control group /system.slice/linger-users.service, ignoring: No data available
machine # [70806.628826] machine systemd[1]: linger-users.service: Failed to read pids.max for control group /system.slice/linger-users.service, ignoring: No data available
machine # [70806.628849] machine systemd[1]: linger-users.service: Deactivated successfully.
machine # [70806.628979] machine systemd[1]: Finished linger-users.service.
machine # [70806.629110] machine systemd[1]: Reached target Multi-User System.
machine # [70806.638070] machine display-manager[315]: [+0.00s] DEBUG: Logging to /var/log/lightdm/lightdm.log
machine # [70806.638070] machine display-manager[315]: [+0.00s] DEBUG: Starting Light Display Manager 1.33.1, UID=0 PID=315
machine # [70806.638070] machine display-manager[315]: [+0.00s] DEBUG: Loading configuration dirs from /nix/store/473dhvk40b92qshlxq6i78a0aalvp0fz-desktops/share/lightdm/lightdm.conf.d
machine # [70806.638070] machine display-manager[315]: [+0.00s] DEBUG: Loading configuration dirs from /etc/xdg/lightdm/lightdm.conf.d
machine # [70806.638070] machine display-manager[315]: [+0.00s] DEBUG: Loading configuration from /etc/lightdm/lightdm.conf
machine # [70806.638433] machine display-manager[315]: [+0.00s] DEBUG: Registered seat module local
machine # [70806.638433] machine display-manager[315]: [+0.00s] DEBUG: Registered seat module xremote
machine # [70806.638433] machine display-manager[315]: [+0.00s] DEBUG: Using D-Bus name org.freedesktop.DisplayManager
machine # [70806.638722] machine display-manager[315]: [+0.00s] DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
machine # [70806.866342] machine dbus-broker-launch[308]: Looking up NSS user entry for 'systemd-timesync'...
machine # [70806.866893] machine dbus-broker-launch[308]: NSS returned no entry for 'systemd-timesync'
machine # [70806.866893] machine dbus-broker-launch[308]: Invalid user-name in /nix/store/kryglyxdgzwwgq42m9v62z9rawsmbf55-system-path/share/dbus-1/system.d/org.freedesktop.timesync1.conf +16: user="systemd-timesync"
machine # [70806.867211] machine dbus-broker-launch[308]: Ignoring duplicate name 'org.freedesktop.Accounts' in service file '/nix/store/i7cjjw67sp69srs0rz7mwh0bv4f9d4r4-accountsservice-26.27.3/share/dbus-1/system-services/org.freedesktop.Accounts.service'
machine # [70806.867235] machine dbus-broker-launch[308]: Ignoring duplicate name 'org.freedesktop.PolicyKit1' in service file '/nix/store/grzwvihb641bhhbkw21jm92iq35jxm83-polkit-127/share/dbus-1/system-services/org.freedesktop.PolicyKit1.service'
machine # [70806.867350] machine systemd[1]: Started D-Bus System Message Bus.
machine # [70806.872150] machine dbus-broker-launch[308]: Ready
machine # [70806.872825] machine display-manager[315]: [+0.23s] DEBUG: Monitoring logind for seats
machine # [70806.872859] machine display-manager[315]: [+0.23s] DEBUG: New seat added from logind: seat0
machine # [70806.872880] machine display-manager[315]: [+0.23s] DEBUG: Seat seat0: Loading properties from config section Seat:*
machine # [70806.872934] machine display-manager[315]: [+0.23s] DEBUG: Seat seat0: Starting
machine # [70806.872934] machine display-manager[315]: [+0.23s] DEBUG: Seat seat0: Creating user session
machine # [70807.009253] machine accounts-daemon[296]: Unable to open /etc/tcb: No such file or directory
machine # [70807.009658] machine dbus-broker-launch[308]: Activation request for 'org.freedesktop.home1' failed: The systemd unit 'dbus-org.freedesktop.home1.service' could not be found.
machine # [70807.009749] machine accounts-daemon[296]: couldn't list homed users: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Could not activate remote peer 'org.freedesktop.home1': activation request failed: unknown unit
machine # [70807.012279] machine systemd[1]: Starting Authorization Manager...
machine # [70808.251527] machine polkitd[326]: Started polkitd version 127
machine # [70808.253705] machine systemd[1]: Started Authorization Manager.
machine # [70808.254129] machine accounts-daemon[296]: started daemon version 26.27.3
machine # [70808.254212] machine systemd[1]: Started Accounts Service.
machine # [70808.254406] machine display-manager[315]: [+1.62s] DEBUG: Loading users from org.freedesktop.Accounts
machine # [70808.254705] machine display-manager[315]: [+1.62s] DEBUG: Seat seat0: Creating display server of type x
machine # [70808.254736] machine display-manager[315]: [+1.62s] DEBUG: Seat seat0: Starting local X display
machine # [70808.254774] machine display-manager[315]: [+1.62s] DEBUG: XServer 0: Logging to /var/log/lightdm/x-0.log
machine # [70808.254803] machine display-manager[315]: [+1.62s] DEBUG: XServer 0: Writing X server authority to /var/run/lightdm/root/:0
machine # [70808.254838] machine display-manager[315]: [+1.62s] DEBUG: XServer 0: Launching X Server
machine # [70808.255096] machine display-manager[315]: [+1.62s] DEBUG: Launching process 336: /nix/store/j5qg3cq7gzn50dg1d7lhw32xdff8gr6h-xserver-wrapper :0 -seat seat0 -auth /var/run/lightdm/root/:0 -nolisten tcp
machine # [70808.255127] machine display-manager[315]: [+1.62s] DEBUG: XServer 0: Waiting for ready signal from X server :0
machine # [70808.255203] machine display-manager[315]: [+1.62s] DEBUG: Acquired bus name org.freedesktop.DisplayManager
machine # [70808.255275] machine display-manager[315]: [+1.62s] DEBUG: Registering seat with bus path /org/freedesktop/DisplayManager/Seat0
machine # [70808.256119] machine systemd[1]: Started Display Manager.
machine # [70808.256303] machine systemd[1]: Reached target Graphical Interface.
machine # [70808.256840] machine systemd[1]: Startup finished in 3.961s.
machine # [70808.272717] machine Xorg[336]: X.Org X Server 1.21.1.24
machine # [70808.272717] machine Xorg[336]: X Protocol Version 11, Revision 0
machine # [70808.272717] machine Xorg[336]: Current Operating System: Linux machine 6.18.59 #1-NixOS SMP PREEMPT_DYNAMIC Mon Oct 26 15:09:28 UTC 2026 x86_64
machine # [70808.272717] machine Xorg[336]: Kernel command line: init=/nix/store/0yl6813lj0h8nk7ci241gypdhz2jih1y-nixos-system-snens-26.05.8cad05a77aea/init nvme.noacpi=1 zfs.zfs_arc_max=10737418240 consoleblank=120 i915.fastboot=1 mem_sleep_default=deep nvme.noacpi=1 consoleblank=120 nohibernate root=fstab splash loglevel=4 lsm=landlock,yama,bpf
machine # [70808.272717] machine Xorg[336]:
machine # [70808.272717] machine Xorg[336]: Current version of pixman: 0.46.4
machine # [70808.272717] machine Xorg[336]:         Before reporting problems, check http://wiki.x.org
machine # [70808.272717] machine Xorg[336]:         to make sure that you have the latest version.
machine # [70808.272717] machine Xorg[336]: Markers: (--) probed, (**) from config file, (==) default setting,
machine # [70808.272717] machine Xorg[336]:         (++) from command line, (!!) notice, (II) informational,
machine # [70808.272889] machine Xorg[336]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
machine # [70808.272889] machine Xorg[336]: (++) Log file: "/var/log/X.0.log", Time: Mon Nov  2 22:52:25 2026
machine # [70808.272889] machine Xorg[336]: (++) Using config file: "/nix/store/n5h640dz7wrxif3aipnby67ckbl9nlvv-xserver.conf"
machine # [70808.272928] machine Xorg[336]: (==) Using config directory: "/etc/X11/xorg.conf.d"
machine # [70808.272928] machine Xorg[336]: (==) Using system config directory "/nix/store/6b3g7991mk805cs4vpr3d7w6c969l60n-xorg-server-21.1.24/share/X11/xorg.conf.d"
machine # [70808.273068] machine Xorg[336]: (==) ServerLayout "Layout[all]"
machine # [70808.273083] machine Xorg[336]: (**) |-->Screen "Screen-dummy[0]" (0)
machine # [70808.273083] machine Xorg[336]: (**) |   |-->Monitor "<default monitor>"
machine # [70808.273199] machine Xorg[336]: (**) |   |-->Device "Device-dummy[0]"
machine # [70808.273219] machine Xorg[336]: (==) No monitor specified for screen "Screen-dummy[0]".
machine # [70808.273219] machine Xorg[336]:         Using a default monitor configuration.
machine # [70808.273240] machine Xorg[336]: (**) Option "DontZap" "on"
machine # [70808.273240] machine Xorg[336]: (**) Option "AllowMouseOpenFail" "on"
machine # [70808.273261] machine Xorg[336]: (**) Allowing byte-swapped clients
machine # [70808.273261] machine Xorg[336]: (==) Automatically adding devices
machine # [70808.273261] machine Xorg[336]: (==) Automatically enabling devices
machine # [70808.273261] machine Xorg[336]: (==) Automatically adding GPU devices
machine # [70808.273297] machine Xorg[336]: (==) Automatically binding GPU devices
machine # [70808.273297] machine Xorg[336]: (==) Max clients allowed: 256, resource mask: 0x1fffff
machine # [70808.273317] machine Xorg[336]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/misc" does not exist.
machine # [70808.273317] machine Xorg[336]:         Entry deleted from font path.
machine # [70808.273317] machine Xorg[336]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/TTF" does not exist.
machine # [70808.273346] machine Xorg[336]:         Entry deleted from font path.
machine # [70808.273346] machine Xorg[336]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/OTF" does not exist.
machine # [70808.273346] machine Xorg[336]:         Entry deleted from font path.
machine # [70808.273346] machine Xorg[336]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/Type1" does not exist.
machine # [70808.273346] machine Xorg[336]:         Entry deleted from font path.
machine # [70808.273398] machine Xorg[336]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/100dpi" does not exist.
machine # [70808.273398] machine Xorg[336]:         Entry deleted from font path.
machine # [70808.273398] machine Xorg[336]: (WW) The directory "/nix/store/7wh4bcxz6q8v1gzsrym4kb2hiqkmad4m-font-util-1.4.2/share/fonts/X11/75dpi" does not exist.
machine # [70808.273398] machine Xorg[336]:         Entry deleted from font path.
machine # [70808.273398] machine Xorg[336]: (**) FontPath set to:
machine # [70808.273398] machine Xorg[336]:         /nix/store/wd3ds9bczacq76k3cvmylj8y1bp6hi8a-font-cursor-misc-1.0.4/share/fonts/X11/misc,
machine # [70808.273398] machine Xorg[336]:         /nix/store/5s1y1mjn60ikaqbzd3hgpfrhfiy1k4px-font-misc-misc-1.1.3/share/fonts/X11/misc,
machine # [70808.273398] machine Xorg[336]:         /nix/store/7v47qc3p5gn83vbdrf0v43vvj2jf0a3r-font-adobe-100dpi-1.0.4/share/fonts/X11/100dpi,
machine # [70808.273398] machine Xorg[336]:         /nix/store/6gmixxy1aiph5728w330ifvrxw3nhjpm-font-adobe-75dpi-1.0.4/share/fonts/X11/75dpi
machine # [70808.273398] machine Xorg[336]: (**) ModulePath set to "/nix/store/1ri343bqmqkflf4rqhigjxch6r5ffvws-xf86-video-dummy-0.4.1/lib/xorg/modules,/nix/store/6b3g7991mk805cs4vpr3d7w6c969l60n-xorg-server-21.1.24/lib/xorg/modules,/nix/store/8wslkim6w306ip8nxk1lljxvpk9vhx69-xf86-input-evdev-2.11.0/lib/xorg/modules,/nix/store/ilzbni2w44h7pisvhgpyiiwakbs1irwy-xf86-input-libinput-1.5.0/lib/xorg/modules"
machine # [70808.273398] machine Xorg[336]: (II) The server relies on udev to provide the list of input devices.
machine # [70808.273398] machine Xorg[336]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
machine # [70808.273398] machine Xorg[336]: (II) Module ABI versions:
machine # [70808.273526] machine Xorg[336]:         X.Org ANSI C Emulation: 0.4
machine # [70808.273526] machine Xorg[336]:         X.Org Video Driver: 25.2
machine # [70808.273526] machine Xorg[336]:         X.Org XInput driver : 24.4
machine # [70808.273526] machine Xorg[336]:         X.Org Server Extension : 10.0
machine # [70808.273706] machine Xorg[336]: (EE) systemd-logind: failed to get session: PID 336 does not belong to any known session
machine # [70808.274645] machine Xorg[336]: (II) xfree86: Adding drm device (/dev/dri/card1)
machine # [70808.274645] machine Xorg[336]: (II) Platform probe for /sys/devices/pci0000:00/0000:00:02.0/drm/card1
machine # [70808.275714] machine Xorg[336]: (--) PCI:*(0@0:2:0) 8086:9a49:f111:0001 rev 1, Mem @ 0x605c000000/16777216, 0x4000000000/268435456, I/O @ 0x00003000/64, BIOS @ 0x????????/131072
machine # [70808.275730] machine Xorg[336]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
machine # [70808.275746] machine Xorg[336]: (II) "glx" will be loaded by default.
machine # [70808.275786] machine Xorg[336]: (II) LoadModule: "glx"
machine # [70808.275883] machine Xorg[336]: (II) Loading /nix/store/6b3g7991mk805cs4vpr3d7w6c969l60n-xorg-server-21.1.24/lib/xorg/modules/extensions/libglx.so
machine # [70808.276800] machine Xorg[336]: (II) Module glx: vendor="X.Org Foundation"
machine # [70808.276819] machine Xorg[336]:         compiled for 1.21.1.24, module version = 1.0.0
machine # [70808.276819] machine Xorg[336]:         ABI class: X.Org Server Extension, version 10.0
machine # [70808.276839] machine Xorg[336]: (II) LoadModule: "dummy"
machine # [70808.276861] machine Xorg[336]: (II) Loading /nix/store/1ri343bqmqkflf4rqhigjxch6r5ffvws-xf86-video-dummy-0.4.1/lib/xorg/modules/drivers/dummy_drv.so
machine # [70808.276917] machine Xorg[336]: (II) Module dummy: vendor="X.Org Foundation"
machine # [70808.276933] machine Xorg[336]:         compiled for 1.21.1.24, module version = 0.4.1
machine # [70808.276944] machine Xorg[336]:         Module class: X.Org Video Driver
machine # [70808.276944] machine Xorg[336]:         ABI class: X.Org Video Driver, version 25.2
machine # [70808.276972] machine Xorg[336]: (II) DUMMY: Driver for Dummy chipsets: dummy
machine # [70808.276972] machine Xorg[336]: (WW) Falling back to old probe method for dummy
machine # [70808.276972] machine Xorg[336]: (WW) VGA arbiter: cannot open kernel arbiter, no multi-card support
machine # [70808.277019] machine Xorg[336]: (II) DUMMY(0): Chipset is a DUMMY
machine # [70808.277019] machine Xorg[336]: (==) DUMMY(0): Depth 24, (--) framebuffer bpp 32
machine # [70808.277019] machine Xorg[336]: (==) DUMMY(0): RGB weight 888
machine # [70808.277019] machine Xorg[336]: (==) DUMMY(0): Default visual is TrueColor
machine # [70808.277060] machine Xorg[336]: (==) DUMMY(0): Using gamma correction (1.0, 1.0, 1.0)
machine # [70808.277060] machine Xorg[336]: (DB) xf86MergeOutputClassOptions unsupported bus type 0
machine # [70808.277060] machine Xorg[336]: (--) DUMMY(0): VideoRAM: 4096 kByte
machine # [70808.277060] machine Xorg[336]: (--) DUMMY(0): Max Clock: 300000 kHz
machine # [70808.277060] machine Xorg[336]: (II) DUMMY(0): <default monitor>: Using default hsync range of 31.50-48.00 kHz
machine # [70808.277060] machine Xorg[336]: (II) DUMMY(0): <default monitor>: Using default vrefresh range of 50.00-70.00 Hz
machine # [70808.277060] machine Xorg[336]: (II) DUMMY(0): <default monitor>: Using default maximum pixel clock of 65.00 MHz
machine # [70808.277131] machine Xorg[336]: (II) DUMMY(0): Clock range:  11.00 to 300.00 MHz
machine # [70808.277131] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x350" (vrefresh out of range)
machine # [70808.277131] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x175" (vrefresh out of range)
machine # [70808.277131] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x400" (vrefresh out of range)
machine # [70808.277131] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x200" (vrefresh out of range)
machine # [70808.277131] machine Xorg[336]: (II) DUMMY(0): Not using default mode "720x400" (vrefresh out of range)
machine # [70808.277131] machine Xorg[336]: (II) DUMMY(0): Not using default mode "360x200" (vrefresh out of range)
machine # [70808.277131] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x480" (vrefresh out of range)
machine # [70808.277131] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x240" (vrefresh out of range)
machine # [70808.277131] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x480" (vrefresh out of range)
machine # [70808.277131] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x240" (vrefresh out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x480" (vrefresh out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x240" (vrefresh out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (vrefresh out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "400x300" (vrefresh out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (vrefresh out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "400x300" (vrefresh out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "400x300" (hsync out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x768i" (vrefresh out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "512x384i" (vrefresh out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "512x384" (hsync out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "512x384" (hsync out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "512x384" (hsync out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1152x864" (hsync out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "576x432" (hsync out of range)
machine # [70808.277237] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x960" (insufficient memory for mode)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x480" (hsync out of range)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x960" (insufficient memory for mode)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x480" (hsync out of range)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x1024" (insufficient memory for mode)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x512" (hsync out of range)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x1024" (insufficient memory for mode)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x512" (hsync out of range)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x1024" (insufficient memory for mode)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x512" (hsync out of range)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x1200" (insufficient memory for mode)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x600" (hsync out of range)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1792x1344" (insufficient memory for mode)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "896x672" (hsync out of range)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1792x1344" (insufficient memory for mode)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "896x672" (hsync out of range)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1856x1392" (insufficient memory for mode)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "928x696" (hsync out of range)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1856x1392" (insufficient memory for mode)
machine # [70808.277414] machine Xorg[336]: (II) DUMMY(0): Not using default mode "928x696" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1440" (insufficient memory for mode)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x720" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1440" (insufficient memory for mode)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x720" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "832x624" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "416x312" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1400x1050" (insufficient memory for mode)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "700x525" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1400x1050" (insufficient memory for mode)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "700x525" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1440" (insufficient memory for mode)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x720" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2048x1536" (insufficient memory for mode)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2048x1536" (insufficient memory for mode)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2048x1536" (insufficient memory for mode)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x768" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x360" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x180" (bad mode clock/interlace/doublescan)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x360" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x180" (bad mode clock/interlace/doublescan)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "720x405" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "360x202" (bad mode clock/interlace/doublescan)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "720x405" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "360x202" (hsync out of range)
machine # [70808.277649] machine Xorg[336]: (II) DUMMY(0): Not using default mode "864x486" (hsync out of range)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "432x243" (hsync out of range)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "864x486" (hsync out of range)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "432x243" (hsync out of range)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x540" (monitor doesn't support reduced blanking)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x576" (monitor doesn't support reduced blanking)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x720" (monitor doesn't support reduced blanking)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x720" (mode clock too high)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1368x768" (insufficient memory for mode)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1368x768" (insufficient memory for mode)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x900" (insufficient memory for mode)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x450" (hsync out of range)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x900" (insufficient memory for mode)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "800x450" (hsync out of range)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1080" (insufficient memory for mode)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x540" (hsync out of range)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1080" (insufficient memory for mode)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x540" (hsync out of range)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2048x1152" (insufficient memory for mode)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x576" (hsync out of range)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2048x1152" (insufficient memory for mode)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1024x576" (hsync out of range)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2560x1440" (insufficient memory for mode)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x720" (hsync out of range)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2560x1440" (insufficient memory for mode)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x720" (hsync out of range)
machine # [70808.277900] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2880x1620" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1440x810" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2880x1620" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1440x810" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "3200x1800" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x900" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "3200x1800" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1600x900" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "3840x2160" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1080" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "3840x2160" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1080" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "4096x2304" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2048x1152" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "4096x2304" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2048x1152" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "5120x2880" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2560x1440" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "5120x2880" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2560x1440" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "7680x4320" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "3840x2160" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "7680x4320" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "3840x2160" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "15360x8640" (insufficient memory for mode)
machine # [70808.278179] machine Xorg[336]: (II) DUMMY(0): Not using default mode "7680x4320" (insufficient memory for mode)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "15360x8640" (insufficient memory for mode)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "7680x4320" (insufficient memory for mode)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x800" (hsync out of range)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x400" (hsync out of range)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x800" (hsync out of range)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x400" (hsync out of range)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1400x900" (insufficient memory for mode)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "700x450" (hsync out of range)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1400x900" (insufficient memory for mode)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "700x450" (hsync out of range)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1680x1050" (insufficient memory for mode)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "840x525" (hsync out of range)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1680x1050" (insufficient memory for mode)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "840x525" (hsync out of range)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1200" (insufficient memory for mode)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x600" (hsync out of range)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1920x1200" (insufficient memory for mode)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "960x600" (hsync out of range)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2560x1600" (insufficient memory for mode)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x800" (hsync out of range)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "2560x1600" (insufficient memory for mode)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Not using default mode "1280x800" (hsync out of range)
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Virtual size is 1024x768 (pitch 1024)
machine # [70808.278399] machine Xorg[336]: (**) DUMMY(0): *Default mode "1024x768": 65.0 MHz, 48.4 kHz, 60.0 Hz
machine # [70808.278399] machine Xorg[336]: (II) DUMMY(0): Modeline "1024x768"x60.0   65.00  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.4 kHz zd)
machine # [70808.278399] machine Xorg[336]: (**) DUMMY(0):  Default mode "1024x576": 46.5 MHz, 35.9 kHz, 59.9 Hz
machine # [70808.278670] machine Xorg[336]: (II) DUMMY(0): Modeline "1024x576"x59.9   46.50  1024 1064 1160 1296  576 579 584 599 -hsync +vsync (35.9 kHz d)
machine # [70808.278670] machine Xorg[336]: (**) DUMMY(0):  Default mode "960x540": 40.8 MHz, 33.5 kHz, 59.6 Hz
machine # [70808.278670] machine Xorg[336]: (II) DUMMY(0): Modeline "960x540"x59.6   40.75  960 992 1088 1216  540 543 548 562 -hsync +vsync (33.5 kHz d)
machine # [70808.278670] machine Xorg[336]: (**) DUMMY(0):  Default mode "800x600": 40.0 MHz, 37.9 kHz, 60.3 Hz
machine # [70808.278670] machine Xorg[336]: (II) DUMMY(0): Modeline "800x600"x60.3   40.00  800 840 968 1056  600 601 605 628 +hsync +vsync (37.9 kHz d)
machine # [70808.278670] machine Xorg[336]: (**) DUMMY(0):  Default mode "800x600": 36.0 MHz, 35.2 kHz, 56.2 Hz
machine # [70808.278670] machine Xorg[336]: (II) DUMMY(0): Modeline "800x600"x56.2   36.00  800 824 896 1024  600 601 603 625 +hsync +vsync (35.2 kHz d)
machine # [70808.278670] machine Xorg[336]: (**) DUMMY(0):  Default mode "640x480": 25.2 MHz, 31.5 kHz, 59.9 Hz
machine # [70808.278670] machine Xorg[336]: (II) DUMMY(0): Modeline "640x480"x59.9   25.18  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz d)
machine # [70808.278670] machine Xorg[336]: (**) DUMMY(0):  Default mode "684x384": 42.6 MHz, 47.8 kHz, 59.9 Hz (D)
machine # [70808.278670] machine Xorg[336]: (II) DUMMY(0): Modeline "684x384"x59.9   42.62  684 720 788 892  384 385 390 399 doublescan -hsync +vsync (47.8 kHz d)
machine # [70808.278670] machine Xorg[336]: (**) DUMMY(0):  Default mode "640x360": 37.2 MHz, 44.8 kHz, 59.9 Hz (D)
machine # [70808.278670] machine Xorg[336]: (II) DUMMY(0): Modeline "640x360"x59.9   37.25  640 672 736 832  360 361 364 374 doublescan -hsync +vsync (44.8 kHz d)
machine # [70808.278670] machine Xorg[336]: (**) DUMMY(0):  Default mode "512x384": 32.5 MHz, 48.4 kHz, 60.0 Hz (D)
machine # [70808.278670] machine Xorg[336]: (II) DUMMY(0): Modeline "512x384"x60.0   32.50  512 524 592 672  384 385 388 403 doublescan -hsync -vsync (48.4 kHz d)
machine # [70808.278670] machine Xorg[336]: (**) DUMMY(0):  Default mode "512x288": 23.2 MHz, 35.9 kHz, 60.0 Hz (D)
machine # [70808.278670] machine Xorg[336]: (II) DUMMY(0): Modeline "512x288"x60.0   23.25  512 532 580 648  288 289 292 299 doublescan -hsync +vsync (35.9 kHz d)
machine # [70808.278670] machine Xorg[336]: (**) DUMMY(0):  Default mode "512x288": 21.0 MHz, 35.5 kHz, 59.9 Hz (D)
machine # [70808.278670] machine Xorg[336]: (II) DUMMY(0): Modeline "512x288"x59.9   21.00  512 536 552 592  288 289 292 296 doublescan +hsync -vsync (35.5 kHz d)
machine # [70808.278670] machine Xorg[336]: (**) DUMMY(0):  Default mode "480x270": 18.6 MHz, 33.3 kHz, 59.8 Hz (D)
machine # [70808.278670] machine Xorg[336]: (II) DUMMY(0): Modeline "480x270"x59.8   18.62  480 504 520 560  270 271 274 278 doublescan +hsync -vsync (33.3 kHz d)
machine # [70808.278670] machine Xorg[336]: (**) DUMMY(0):  Default mode "480x270": 20.4 MHz, 33.5 kHz, 59.6 Hz (D)
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Modeline "480x270"x59.6   20.38  480 496 544 608  270 271 274 281 doublescan -hsync +vsync (33.5 kHz d)
machine # [70808.278878] machine Xorg[336]: (**) DUMMY(0):  Default mode "400x300": 20.0 MHz, 37.9 kHz, 60.3 Hz (D)
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Modeline "400x300"x60.3   20.00  400 420 484 528  300 300 302 314 doublescan +hsync +vsync (37.9 kHz d)
machine # [70808.278878] machine Xorg[336]: (**) DUMMY(0):  Default mode "400x300": 18.0 MHz, 35.2 kHz, 56.3 Hz (D)
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Modeline "400x300"x56.3   18.00  400 412 448 512  300 300 301 312 doublescan +hsync +vsync (35.2 kHz d)
machine # [70808.278878] machine Xorg[336]: (**) DUMMY(0):  Default mode "320x240": 12.6 MHz, 31.5 kHz, 60.1 Hz (D)
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Modeline "320x240"x60.1   12.59  320 328 376 400  240 245 246 262 doublescan -hsync -vsync (31.5 kHz d)
machine # [70808.278878] machine Xorg[336]: (==) DUMMY(0): DPI set to (96, 96)
machine # [70808.278878] machine Xorg[336]: (II) Loading sub module "fb"
machine # [70808.278878] machine Xorg[336]: (II) LoadModule: "fb"
machine # [70808.278878] machine Xorg[336]: (II) Module "fb" already built-in
machine # [70808.278878] machine Xorg[336]: (II) Loading sub module "ramdac"
machine # [70808.278878] machine Xorg[336]: (II) LoadModule: "ramdac"
machine # [70808.278878] machine Xorg[336]: (II) Module "ramdac" already built-in
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Output DUMMY0 has no monitor section
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Output DUMMY0 has no monitor section
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x5555558651b0) and output DUMMY0 (0x555555865c80)
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Output DUMMY1 has no monitor section
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x5555558660a0) and output DUMMY1 (0x555555866b70)
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Output DUMMY2 has no monitor section
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x555555866fb0) and output DUMMY2 (0x555555867a80)
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Output DUMMY3 has no monitor section
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x555555867ea0) and output DUMMY3 (0x555555868970)
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Output DUMMY4 has no monitor section
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x555555868dc0) and output DUMMY4 (0x555555869890)
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Output DUMMY5 has no monitor section
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x555555869cb0) and output DUMMY5 (0x55555586a7c0)
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Output DUMMY6 has no monitor section
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x55555586ac20) and output DUMMY6 (0x55555586b6f0)
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Output DUMMY7 has no monitor section
machine # [70808.278878] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x55555586bb10) and output DUMMY7 (0x55555586c630)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Output DUMMY8 has no monitor section
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x55555586caa0) and output DUMMY8 (0x55555586d570)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Output DUMMY9 has no monitor section
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x55555586d990) and output DUMMY9 (0x55555586e4c0)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Output DUMMY10 has no monitor section
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x55555586e940) and output DUMMY10 (0x55555586f410)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Output DUMMY11 has no monitor section
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x55555586f830) and output DUMMY11 (0x555555870370)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Output DUMMY12 has no monitor section
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x555555870800) and output DUMMY12 (0x5555558712d0)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Output DUMMY13 has no monitor section
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x5555558716f0) and output DUMMY13 (0x555555872240)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Output DUMMY14 has no monitor section
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x5555558726e0) and output DUMMY14 (0x5555558731b0)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Output DUMMY15 has no monitor section
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Created crtc (0x5555558735d0) and output DUMMY15 (0x555555874130)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Not using default mode "684x384" (doublescan mode not supported)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Not using default mode "640x360" (doublescan mode not supported)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Not using default mode "512x384" (doublescan mode not supported)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Not using default mode "512x288" (doublescan mode not supported)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Not using default mode "512x288" (doublescan mode not supported)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Not using default mode "480x270" (doublescan mode not supported)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Not using default mode "480x270" (doublescan mode not supported)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Not using default mode "400x300" (doublescan mode not supported)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Not using default mode "400x300" (doublescan mode not supported)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Not using default mode "320x240" (doublescan mode not supported)
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Printing probed modes for output DUMMY0
machine # [70808.279167] machine Xorg[336]: (II) DUMMY(0): Modeline "1024x768"x60.0   65.00  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.4 kHz UzdP)
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Modeline "1024x576"x59.9   46.50  1024 1064 1160 1296  576 579 584 599 -hsync +vsync (35.9 kHz d)
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Modeline "960x540"x59.6   40.75  960 992 1088 1216  540 543 548 562 -hsync +vsync (33.5 kHz d)
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Modeline "800x600"x60.3   40.00  800 840 968 1056  600 601 605 628 +hsync +vsync (37.9 kHz d)
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Modeline "800x600"x56.2   36.00  800 824 896 1024  600 601 603 625 +hsync +vsync (35.2 kHz d)
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Modeline "640x480"x59.9   25.18  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz d)
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY1
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY2
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY3
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY4
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY5
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY6
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY7
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY8
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY9
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY10
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY11
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY12
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY13
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY14
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): EDID for output DUMMY15
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY0 connected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY1 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY2 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY3 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY4 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY5 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY6 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY7 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY8 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY9 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY10 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY11 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY12 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY13 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY14 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY15 disconnected
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Using user preference for initial modes
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Output DUMMY0 using initial mode 1024x768 +0+0
machine # [70808.279451] machine Xorg[336]: (II) DUMMY(0): Using 256 scanlines of offscreen memory
machine # [70808.279451] machine Xorg[336]: (==) DUMMY(0): Backing store enabled
machine # [70808.279451] machine Xorg[336]: (==) DUMMY(0): Silken mouse enabled
machine # [70808.279864] machine Xorg[336]: (II) Initializing extension Generic Event Extension
machine # [70808.279864] machine Xorg[336]: (II) Initializing extension SHAPE
machine # [70808.279864] machine Xorg[336]: (II) Initializing extension MIT-SHM
machine # [70808.279864] machine Xorg[336]: (II) Initializing extension XInputExtension
machine # [70808.279864] machine Xorg[336]: (II) Initializing extension XTEST
machine # [70808.279864] machine Xorg[336]: (II) Initializing extension BIG-REQUESTS
machine # [70808.279864] machine Xorg[336]: (II) Initializing extension SYNC
machine # [70808.279864] machine Xorg[336]: (II) Initializing extension XKEYBOARD
machine # [70808.279864] machine Xorg[336]: (II) Initializing extension XC-MISC
machine # [70808.279864] machine Xorg[336]: (II) Initializing extension SECURITY
machine # [70808.279864] machine Xorg[336]: (II) Initializing extension XFIXES
machine # [70808.279864] machine Xorg[336]: (II) Initializing extension RENDER
machine # [70808.279864] machine Xorg[336]: (II) Initializing extension RANDR
machine # [70808.279864] machine Xorg[336]: (II) Initializing extension COMPOSITE
machine # [70808.279987] machine Xorg[336]: (II) Initializing extension DAMAGE
machine # [70808.279987] machine Xorg[336]: (II) Initializing extension MIT-SCREEN-SAVER
machine # [70808.279987] machine Xorg[336]: (II) Initializing extension DOUBLE-BUFFER
machine # [70808.280040] machine Xorg[336]: (II) Initializing extension RECORD
machine # [70808.280092] machine Xorg[336]: (II) Initializing extension DPMS
machine # [70808.280102] machine Xorg[336]: (II) Initializing extension Present
machine # [70808.280154] machine Xorg[336]: (II) Initializing extension DRI3
machine # [70808.280165] machine Xorg[336]: (II) Initializing extension X-Resource
machine # [70808.280214] machine Xorg[336]: (II) Initializing extension XVideo
machine # [70808.280267] machine Xorg[336]: (II) Initializing extension XVideo-MotionCompensation
machine # [70808.280311] machine Xorg[336]: (II) Initializing extension GLX
machine # [70808.280345] machine Xorg[336]: (II) AIGLX: Screen 0 is not DRI2 capable
machine # [70808.281119] machine Xorg[336]: (II) IGLX: Loaded and initialized swrast
machine # [70808.281135] machine Xorg[336]: (II) GLX: Initialized DRISWRAST GL provider for screen 0
machine # [70808.281150] machine Xorg[336]: (II) Initializing extension XFree86-VidModeExtension
machine # [70808.281210] machine Xorg[336]: (II) Initializing extension XFree86-DGA
machine # [70808.281265] machine Xorg[336]: (II) Initializing extension XFree86-DRI
machine # [70808.281291] machine Xorg[336]: (II) Initializing extension DRI2
machine # [70808.281327] machine Xorg[336]: (II) DUMMY(0): Setting screen physical size to 270 x 203
machine # [70808.298784] machine Xorg[351]: The XKEYBOARD keymap compiler (xkbcomp) reports:
machine # [70808.298784] machine Xorg[351]: > Warning:          Multiple symbols for level 1/group 1 on key <FK23>
machine # [70808.298784] machine Xorg[351]: >                   Using F23, ignoring XF86TouchpadOff
machine # [70808.298784] machine Xorg[351]: > Warning:          Symbol map for key <FK23> redefined
machine # [70808.298784] machine Xorg[351]: >                   Using last definition for conflicting fields
machine # [70808.298784] machine Xorg[351]: > Warning:          Symbol map for key <FK24> redefined
machine # [70808.298784] machine Xorg[351]: >                   Using last definition for conflicting fields
machine # [70808.298784] machine Xorg[351]: > Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOn
machine # [70808.298784] machine Xorg[351]: > Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOff
machine # [70808.298784] machine Xorg[351]: > Warning:          Could not resolve keysym XF86ActionOnSelection
machine # [70808.298784] machine Xorg[351]: > Warning:          Could not resolve keysym XF86ContextualInsert
machine # [70808.298784] machine Xorg[351]: > Warning:          Could not resolve keysym XF86ContextualQuery
machine # [70808.299499] machine Xorg[351]: Errors from xkbcomp are not fatal to the X server
machine # [70808.318134] machine Xorg[336]: (II) config/udev: Adding drm device (/dev/dri/card1)
machine # [70808.318208] machine Xorg[336]: (II) xfree86: Adding drm device (/dev/dri/card1)
machine # [70808.318223] machine Xorg[336]: (II) Platform probe for /sys/devices/pci0000:00/0000:00:02.0/drm/card1
machine # [70808.323867] machine display-manager[315]: [+1.69s] DEBUG: Got signal 10 from process 336
machine # [70808.323935] machine display-manager[315]: [+1.69s] DEBUG: XServer 0: Got signal from X server :0
machine # [70808.323935] machine display-manager[315]: [+1.69s] DEBUG: XServer 0: Connecting to XServer :0
machine # [70808.324561] machine display-manager[315]: [+1.69s] DEBUG: Seat seat0: Display server ready, starting session authentication
machine # [70808.324598] machine display-manager[315]: [+1.69s] DEBUG: Session: Not setting XDG_VTNR
machine # [70808.324764] machine display-manager[315]: [+1.69s] DEBUG: Session pid=354: Started with service 'lightdm-autologin', username 'root'
machine # [70808.326786] machine lightdm[354]: pam_succeed_if(lightdm-autologin:auth): no condition detected; module succeeded
machine # [70808.328854] machine display-manager[315]: [+1.69s] DEBUG: Session pid=354: Authentication complete with return value 0: Success
machine # [70808.328888] machine display-manager[315]: [+1.69s] DEBUG: Seat seat0: Session authenticated, running command
machine # [70808.328888] machine display-manager[315]: [+1.69s] DEBUG: Registering session with bus path /org/freedesktop/DisplayManager/Session0
machine # [70808.329346] machine display-manager[315]: [+1.69s] DEBUG: Session pid=354: Not setting XDG_VTNR
machine # [70808.329374] machine display-manager[315]: [+1.69s] DEBUG: Session pid=354: Running command /nix/store/7zs7nmkd9gg8cr66mrr5ad48rj2cf1rr-xsession-wrapper /nix/store/6lfciwjx3njqi14xj0dh0bfas9gphg4p-xsession
machine # [70808.329464] machine display-manager[315]: [+1.69s] DEBUG: Creating shared data directory /var/lib/lightdm-data/root
machine # [70808.329563] machine display-manager[315]: [+1.69s] DEBUG: Session pid=354: Logging to .xsession-errors
machine # [70808.329843] machine lightdm[354]: Failed to open CK session: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable
machine # [70808.339983] machine display-manager[354]: Error opening audit socket: Address family not supported by protocol
machine # [70808.349794] machine systemctl[362]: Failed to connect to user scope bus via local transport: $DBUS_SESSION_BUS_ADDRESS and $XDG_RUNTIME_DIR not defined (consider using --machine=<user>@.host --user to connect to bus of other user)
machine # [70808.355496] machine systemctl[367]: Failed to connect to user scope bus via local transport: $DBUS_SESSION_BUS_ADDRESS and $XDG_RUNTIME_DIR not defined (consider using --machine=<user>@.host --user to connect to bus of other user)
machine # [70808.379112] machine xsession[369]: IceWM: Warning: Could not load font "Sans Mono:monospace:size=12DejaVu Sans:size=12:lang=en-us".
[5.68s] machine: (finished: waiting for the X11 server, in 4.65 seconds)
[5.68s] machine: must succeed: systemd-run --quiet --collect --service-type=exec --unit=nixos-test-vnc /nix/store/5hhi1jjs0x6d9wsi7cqmrpzjr1xi7vc8-x11vnc-0.9.17/bin/x11vnc -display :0 -auth /root/.Xauthority -unixsock /tmp/shared/tmpsdmkj6du/vnc.sock -desktop 'machine (nspawn)' -nopw -rfbport 0 -rfbportv6 0
[5.70s] machine: (finished: must succeed: systemd-run --quiet --collect --service-type=exec --unit=nixos-test-vnc /nix/store/5hhi1jjs0x6d9wsi7cqmrpzjr1xi7vc8-x11vnc-0.9.17/bin/x11vnc -display :0 -auth /root/.Xauthority -unixsock /tmp/shared/tmpsdmkj6du/vnc.sock -desktop 'machine (nspawn)' -nopw -rfbport 0 -rfbportv6 0, in 0.03 seconds)
machine # [70808.671183] machine systemd[1]: Starting [systemd-run] /nix/store/5hhi1jjs0x6d9wsi7cqmrpzjr1xi7vc8-x11vnc-0.9.17/bin/x11vnc -display :0 -auth /root/.Xauthority -unixsock /tmp/shared/tmpsdmkj6du/vnc.sock -desktop "machine (nspawn)" -nopw -rfbport 0 -rfbportv6 0...
machine # [70808.687923] machine systemd[1]: Started [systemd-run] /nix/store/5hhi1jjs0x6d9wsi7cqmrpzjr1xi7vc8-x11vnc-0.9.17/bin/x11vnc -display :0 -auth /root/.Xauthority -unixsock /tmp/shared/tmpsdmkj6du/vnc.sock -desktop "machine (nspawn)" -nopw -rfbport 0 -rfbportv6 0.
machine # [70808.691732] machine x11vnc[375]: 02/11/2026 22:52:25 passing arg to libvncserver: -desktop
machine # [70808.691732] machine x11vnc[375]: 02/11/2026 22:52:25 passing arg to libvncserver: machine (nspawn)
machine # [70808.691732] machine x11vnc[375]: 02/11/2026 22:52:25 passing arg to libvncserver: -rfbport
machine # [70808.691732] machine x11vnc[375]: 02/11/2026 22:52:25 passing arg to libvncserver: 0
machine # [70808.691732] machine x11vnc[375]: 02/11/2026 22:52:25 passing arg to libvncserver: -rfbportv6
machine # [70808.691732] machine x11vnc[375]: 02/11/2026 22:52:25 passing arg to libvncserver: 0
machine # [70808.692441] machine x11vnc[375]: 02/11/2026 22:52:25 x11vnc version: 0.9.17 lastmod: 2025-04-11  pid: 375
machine # [70808.692644] machine x11vnc[375]: 02/11/2026 22:52:25 Using X display :0
machine # [70808.692670] machine x11vnc[375]: 02/11/2026 22:52:25 rootwin: 0x246 reswin: 0x400001 dpy: 0x55940e80
machine # [70808.692690] machine x11vnc[375]: 02/11/2026 22:52:25
machine # [70808.692690] machine x11vnc[375]: 02/11/2026 22:52:25 ------------------ USEFUL INFORMATION ------------------
machine # [70808.703593] machine x11vnc[375]: 02/11/2026 22:52:25 X DAMAGE available on display, using it for polling hints.
machine # [70808.703593] machine x11vnc[375]: 02/11/2026 22:52:25   To disable this behavior use: '-noxdamage'
machine # [70808.703593] machine x11vnc[375]: 02/11/2026 22:52:25
machine # [70808.703593] machine x11vnc[375]: 02/11/2026 22:52:25   Most compositing window managers like 'compiz' or 'beryl'
machine # [70808.703593] machine x11vnc[375]: 02/11/2026 22:52:25   cause X DAMAGE to fail, and so you may not see any screen
machine # [70808.703593] machine x11vnc[375]: 02/11/2026 22:52:25   updates via VNC.  Either disable 'compiz' (recommended) or
machine # [70808.703593] machine x11vnc[375]: 02/11/2026 22:52:25   supply the x11vnc '-noxdamage' command line option.
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25 Wireframing: -wireframe mode is in effect for window moves.
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25   If this yields undesired behavior (poor response, painting
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25   errors, etc) it may be disabled:
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25    - use '-nowf' to disable wireframing completely.
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25    - use '-nowcr' to disable the Copy Rectangle after the
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25      moved window is released in the new position.
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25   Also see the -help entry for tuning parameters.
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25   You can press 3 Alt_L's (Left "Alt" key) in a row to
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25   repaint the screen, also see the -fixscreen option for
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25   periodic repaints.
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25 XFIXES available on display, resetting cursor mode
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25   to: '-cursor most'.
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25   to disable this behavior use: '-cursor arrow'
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25   or '-noxfixes'.
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25 using XFIXES for cursor drawing.
machine # [70808.703824] machine x11vnc[375]: 02/11/2026 22:52:25 GrabServer control via XTEST.
machine # [70808.704743] machine x11vnc[375]: 02/11/2026 22:52:25
machine # [70808.704743] machine x11vnc[375]: 02/11/2026 22:52:25 Scroll Detection: -scrollcopyrect mode is in effect to
machine # [70808.704743] machine x11vnc[375]: 02/11/2026 22:52:25   use RECORD extension to try to detect scrolling windows
machine # [70808.704806] machine x11vnc[375]: 02/11/2026 22:52:25   (induced by either user keystroke or mouse input).
machine # [70808.704806] machine x11vnc[375]: 02/11/2026 22:52:25   If this yields undesired behavior (poor response, painting
machine # [70808.704806] machine x11vnc[375]: 02/11/2026 22:52:25   errors, etc) it may be disabled via: '-noscr'
machine # [70808.704806] machine x11vnc[375]: 02/11/2026 22:52:25   Also see the -help entry for tuning parameters.
machine # [70808.704806] machine x11vnc[375]: 02/11/2026 22:52:25   You can press 3 Alt_L's (Left "Alt" key) in a row to
machine # [70808.704806] machine x11vnc[375]: 02/11/2026 22:52:25   repaint the screen, also see the -fixscreen option for
machine # [70808.704806] machine x11vnc[375]: 02/11/2026 22:52:25   periodic repaints.
machine # [70808.704933] machine x11vnc[375]: 02/11/2026 22:52:25
machine # [70808.704933] machine x11vnc[375]: 02/11/2026 22:52:25 XKEYBOARD: number of keysyms per keycode 7 is greater
machine # [70808.704933] machine x11vnc[375]: 02/11/2026 22:52:25   than 4 and 51 keysyms are mapped above 4.
machine # [70808.704933] machine x11vnc[375]: 02/11/2026 22:52:25   Automatically switching to -xkb mode.
machine # [70808.704933] machine x11vnc[375]: 02/11/2026 22:52:25   If this makes the key mapping worse you can
machine # [70808.704933] machine x11vnc[375]: 02/11/2026 22:52:25   disable it with the "-noxkb" option.
machine # [70808.704933] machine x11vnc[375]: 02/11/2026 22:52:25   Also, remember "-remap DEAD" for accenting characters.
machine # [70808.704933] machine x11vnc[375]: 02/11/2026 22:52:25
machine # [70808.705186] machine x11vnc[375]: 02/11/2026 22:52:25 X FBPM extension not supported.
machine # [70808.705208] machine x11vnc[375]: Xlib:  extension "DPMS" missing on display ":0".
machine # [70808.705227] machine x11vnc[375]: 02/11/2026 22:52:25 X display is not capable of DPMS.
machine # [70808.705227] machine x11vnc[375]: 02/11/2026 22:52:25 --------------------------------------------------------
machine # [70808.705227] machine x11vnc[375]: 02/11/2026 22:52:25
machine # [70808.705418] machine x11vnc[375]: 02/11/2026 22:52:25 Default visual ID: 0x21
machine # [70808.707785] machine x11vnc[375]: 02/11/2026 22:52:25 Read initial data from X display into framebuffer.
machine # [70808.707859] machine x11vnc[375]: 02/11/2026 22:52:25 initialize_screen: fb_depth/fb_bpp/fb_Bpl 24/32/4096
machine # [70808.707906] machine x11vnc[375]: 02/11/2026 22:52:25 listening on unix socket: /tmp/shared/tmpsdmkj6du/vnc.sock fd=8
machine # [70808.707906] machine x11vnc[375]: 02/11/2026 22:52:25
machine # [70808.707941] machine x11vnc[375]: 02/11/2026 22:52:25 X display :0 is 32bpp depth=24 true color
machine # [70808.708650] machine x11vnc[375]: 02/11/2026 22:52:25
machine # [70808.708695] machine x11vnc[375]: 02/11/2026 22:52:25 Not listening on IPv6 interface.
machine # [70808.708771] machine x11vnc[375]: 02/11/2026 22:52:25
machine # [70808.708771] machine x11vnc[375]: 02/11/2026 22:52:25 Xinerama is present and active (e.g. multi-head).
machine # [70808.708813] machine x11vnc[375]: 02/11/2026 22:52:25 Xinerama: number of sub-screens: 1
machine # [70808.708813] machine x11vnc[375]: 02/11/2026 22:52:25 Xinerama: no blackouts needed (only one sub-screen)
machine # [70808.708813] machine x11vnc[375]: 02/11/2026 22:52:25
machine # [70808.710202] machine x11vnc[375]: 02/11/2026 22:52:25 fb read rate: 2555 MB/sec
machine # [70808.710202] machine x11vnc[375]: 02/11/2026 22:52:25 fast read: reset -wait  ms to: 10
machine # [70808.710245] machine x11vnc[375]: 02/11/2026 22:52:25 fast read: reset -defer ms to: 10
machine # [70808.710668] machine x11vnc[375]: 02/11/2026 22:52:25 The X server says there are 10 mouse buttons.
machine # [70808.710716] machine x11vnc[375]: 02/11/2026 22:52:25 screen setup finished.
machine # [70808.710741] machine x11vnc[375]: ******************************************************************************
machine # [70808.710741] machine x11vnc[375]: Have you tried the x11vnc '-ncache' VNC client-side pixel caching feature yet?
machine # [70808.710741] machine x11vnc[375]: The scheme stores pixel data offscreen on the VNC viewer side for faster
machine # [70808.710741] machine x11vnc[375]: retrieval.  It should work with any VNC viewer.  Try it by running:
machine # [70808.710741] machine x11vnc[375]:     x11vnc -ncache 10 ...
machine # [70808.710741] machine x11vnc[375]: One can also add -ncache_cr for smooth 'copyrect' window motion.
machine # [70808.710741] machine x11vnc[375]: More info: http://www.karlrunge.com/x11vnc/faq.html#faq-client-caching
[6.21s] machine: VNC viewer running (pid 439)

TigerVNC v1.16.2
Built on: 1980-01-01 00:00
Copyright (C) 1999-2026 TigerVNC team and many others (see README.rst)
See https://www.tigervnc.org for information on TigerVNC.

Mon Nov  2 22:52:26 2026
 DecodeManager: Detected 8 CPU core(s)
 DecodeManager: Creating 4 decoder thread(s)
 CConn:       Connected to socket /tmp/shared/tmpsdmkj6du/vnc.sock
 CConnection: Server supports RFB protocol version 3.8
 CConnection: Using RFB protocol version 3.8
 CConnection: Choosing security type None(1)
Fontconfig warning: using without calling FcInit()
Fontconfig error: Cannot load default config file: File not found
[6.55s] machine: must fail: ss -H -lntp | grep -w x11vnc
[6.58s] machine: (finished: must fail: ss -H -lntp | grep -w x11vnc, in 0.03 seconds)
[6.58s] machine: waiting for a window to appear
[6.58s] machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
[6.59s] machine: (finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.01 seconds)
machine # [70809.342151] machine x11vnc[375]: 02/11/2026 22:52:26   0 other clients
machine # [70809.342151] machine x11vnc[375]: 02/11/2026 22:52:26 setsockopt failed: can't set TCP_NODELAY flag, non TCP socket?: Operation not supported
machine # [70809.342277] machine x11vnc[375]: 02/11/2026 22:52:26 webSocketsHandshake: unknown connection error
machine # [70809.342277] machine x11vnc[375]: 02/11/2026 22:52:26 Client localhost gone
machine # [70809.342277] machine x11vnc[375]: 02/11/2026 22:52:26 Statistics             events    Transmit/ RawEquiv ( saved)
machine # [70809.342277] machine x11vnc[375]: 02/11/2026 22:52:26  TOTALS              :      0 |         0/        0 (  0.0%)
machine # [70809.342277] machine x11vnc[375]: 02/11/2026 22:52:26 Statistics             events    Received/ RawEquiv ( saved)
machine # [70809.342277] machine x11vnc[375]: 02/11/2026 22:52:26  TOTALS              :      0 |         0/        0 (  0.0%)
machine # [70809.352358] machine x11vnc[375]: 02/11/2026 22:52:26   0 other clients
machine # [70809.352358] machine x11vnc[375]: 02/11/2026 22:52:26 setsockopt failed: can't set TCP_NODELAY flag, non TCP socket?: Operation not supported
machine # [70809.452547] machine x11vnc[375]: 02/11/2026 22:52:26 Normal socket connection
machine # [70809.452772] machine x11vnc[375]: 02/11/2026 22:52:26 Disabled X server key autorepeat.
machine # [70809.452772] machine x11vnc[375]: 02/11/2026 22:52:26   to force back on run: 'xset r on' (3 times)
machine # [70809.452772] machine x11vnc[375]: 02/11/2026 22:52:26 incr accepted_client=1 for localhost:0  sock=9
machine # [70809.452772] machine x11vnc[375]: 02/11/2026 22:52:26 unix sock client: /tmp/shared/tmpsdmkj6du/vnc.sock
machine # [70809.452864] machine x11vnc[375]: 02/11/2026 22:52:26 Client Protocol Version 3.8
machine # [70809.452864] machine x11vnc[375]: 02/11/2026 22:52:26 Protocol version sent 3.8, using 3.8
machine # [70809.453069] machine x11vnc[375]: 02/11/2026 22:52:26 rfbProcessClientSecurityType: executing handler for type 1
machine # [70809.453069] machine x11vnc[375]: 02/11/2026 22:52:26 rfbProcessClientSecurityType: returning securityResult for client rfb version >= 3.8
machine # [70809.471779] machine x11vnc[375]: 02/11/2026 22:52:26 rfbProcessClientNormalMessage: ignoring unsupported encoding type Enc(0xFFFFFEC6)
machine # [70809.471779] machine x11vnc[375]: 02/11/2026 22:52:26 rfbProcessClientNormalMessage: ignoring unsupported encoding type Enc(0x574D5664)
machine # [70809.471779] machine x11vnc[375]: 02/11/2026 22:52:26 Enabling full-color cursor updates for client /tmp/shared/tmpsdmkj6du/vnc.sock
machine # [70809.471779] machine x11vnc[375]: 02/11/2026 22:52:26 Enabling X-style cursor updates for client /tmp/shared/tmpsdmkj6du/vnc.sock
machine # [70809.471779] machine x11vnc[375]: 02/11/2026 22:52:26 rfbProcessClientNormalMessage: ignoring unsupported encoding type Enc(0x574D5666)
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 Enabling NewFBSize protocol extension for client /tmp/shared/tmpsdmkj6du/vnc.sock
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 Enabling ExtDesktopSize protocol extension for client /tmp/shared/tmpsdmkj6du/vnc.sock
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 rfbProcessClientNormalMessage: ignoring unsupported encoding type Enc(0xFFFFFEFB)
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 rfbProcessClientNormalMessage: ignoring unsupported encoding type Enc(0x574D5668)
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 rfbProcessClientNormalMessage: ignoring unsupported encoding type Enc(0xFFFFFECD)
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 Enabling LastRect protocol extension for client /tmp/shared/tmpsdmkj6du/vnc.sock
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 rfbProcessClientNormalMessage: ignoring unsupported encoding type Enc(0xFFFFFEC7)
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 rfbProcessClientNormalMessage: ignoring unsupported encoding type Enc(0xFFFFFEC8)
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 rfbProcessClientNormalMessage: ignoring unsupported encoding type Enc(0xFFFFFEFE)
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 rfbProcessClientNormalMessage: ignoring unsupported encoding type Enc(0xFFFFFEC4)
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 rfbProcessClientNormalMessage: ignoring unsupported encoding type Enc(0x00000032)
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 rfbProcessClientNormalMessage: ignoring unsupported encoding type Enc(0x00000015)
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 Using compression level 2 for client /tmp/shared/tmpsdmkj6du/vnc.sock
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 Using image quality level 8 for client /tmp/shared/tmpsdmkj6du/vnc.sock
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 Using JPEG subsampling 0, Q92 for client /tmp/shared/tmpsdmkj6du/vnc.sock
machine # [70809.471949] machine x11vnc[375]: 02/11/2026 22:52:26 Using tight encoding for client /tmp/shared/tmpsdmkj6du/vnc.sock
machine # [70809.494552] machine x11vnc[375]: 02/11/2026 22:52:26 Sending rfbEncodingExtDesktopSize for size (1024x768)
machine # [70809.963643] machine x11vnc[375]: 02/11/2026 22:52:26 client_set_net: /tmp/shared/tmpsdmkj6du/vnc.sock  0.0000
machine # [70809.963879] machine x11vnc[375]: 02/11/2026 22:52:26 created   xdamage object: 0x400024
machine # [70809.964287] machine x11vnc[375]: 02/11/2026 22:52:26 copy_tiles: allocating first_line at size 33
[7.59s] machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
[7.59s] machine: (finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.01 seconds)
[7.59s] machine: (finished: waiting for a window to appear, in 1.01 seconds)
[7.70s] machine: waiting for success: test "$(xdotool getwindowfocus getwindowname)" = input-test
[7.71s] machine: (finished: waiting for success: test "$(xdotool getwindowfocus getwindowname)" = input-test, in 0.01 seconds)
[9.60s] machine: waiting for success: grep -qx viewer-input /tmp/viewer-input
[9.60s] machine: (finished: waiting for success: grep -qx viewer-input /tmp/viewer-input, in 0.00 seconds)
[9.60s] (finished: subtest: type through the viewer, in 8.57 seconds)
[9.60s] subtest: closing the viewer leaves the container running

Mon Nov  2 22:52:29 2026
 Touch:       Invalid window 0x00400005 specified for pointer grab
[9.60s] machine: waiting for failure: pgrep -x x11vnc
X_ChangeProperty: BadWindow (invalid Window parameter) 0x400005
X_ChangeProperty: BadWindow (invalid Window parameter) 0x400005
X_ChangeProperty: BadWindow (invalid Window parameter) 0x400005
X_ChangeProperty: BadWindow (invalid Window parameter) 0x400005
 Touch:       Invalid window 0x004000ca specified for pointer grab
 Touch:       Invalid window 0x004000ca specified for pointer grab
 DecodeManager:     Tight: 50 rects, 988.704 kpixels
 DecodeManager:            8.78906 KiB (1:439.491 ratio)
 DecodeManager:   Total: 50 rects, 988.704 kpixels
 DecodeManager:          8.78906 KiB (1:439.491 ratio)
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Multiple symbols for level 1/group 1 on key <FK23>
>                   Using F23, ignoring XF86TouchpadOff
> Warning:          Symbol map for key <FK23> redefined
>                   Using last definition for conflicting fields
> Warning:          Symbol map for key <FK24> redefined
>                   Using last definition for conflicting fields
> Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOn
> Warning:          Could not resolve keysym XF86ElectronicPrivacyScreenOff
> Warning:          Could not resolve keysym XF86ActionOnSelection
> Warning:          Could not resolve keysym XF86ContextualInsert
> Warning:          Could not resolve keysym XF86ContextualQuery
Errors from xkbcomp are not fatal to the X server
[9.71s] machine: VNC viewer exited (status 0)
Failed to stop nixos-test-vnc.service: Unit nixos-test-vnc.service not loaded.
machine # [70812.617901] machine x11vnc[375]: 02/11/2026 22:52:29 client_count: 0
machine # [70812.618165] machine x11vnc[375]: 02/11/2026 22:52:29 Restored X server key autorepeat to: 1
machine # [70812.618165] machine x11vnc[375]: 02/11/2026 22:52:29 viewer exited.
machine # [70812.618165] machine x11vnc[375]: 02/11/2026 22:52:29 deleted 32 tile_row polling images.
machine # [70812.618165] machine x11vnc[375]: 02/11/2026 22:52:29 deleting unix sock: /tmp/shared/tmpsdmkj6du/vnc.sock
machine # [70812.619905] machine systemd[1]: nixos-test-vnc.service: Failed to read pids.max for control group /system.slice/nixos-test-vnc.service, ignoring: No data available
machine # [70812.619926] machine systemd[1]: nixos-test-vnc.service: Failed to read pids.max for control group /system.slice/nixos-test-vnc.service, ignoring: No data available
machine # [70812.619940] machine systemd[1]: nixos-test-vnc.service: Deactivated successfully.
[10.62s] machine: (finished: waiting for failure: pgrep -x x11vnc, in 1.01 seconds)
[10.62s] machine: must succeed: test -s /tmp/viewer-input
[10.62s] machine: (finished: must succeed: test -s /tmp/viewer-input, in 0.00 seconds)
[10.62s] (finished: subtest: closing the viewer leaves the container running, in 1.02 seconds)
[10.62s] cleanup
[10.62s] kill NspawnMachine (pid 50)
[10.64s] (finished: cleanup, in 0.02 seconds)
[10.64s] (finished: run the VM test script, in 10.62 seconds)
[10.64s] test script finished in 10.62s
[10.64s] cleanup
[10.64s] (finished: cleanup, in 0.00 seconds)
Container machine terminated by signal KILL.
/nix/store/41dyv1a712gcdhqfw53fwi59l5qpxcyc-container-test-run-nspawn-interactive
```
