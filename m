From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.nspawn-interactive: use standard wait timeouts
Date: Sun, 25 Oct 2026 14:44:44 +0000
Message-ID: <578540.c6399049852@nixpkgs.nixlore.dev>
In-Reply-To: <578540@nixpkgs.nixlore.dev>
References: <578540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578540#issuecomment-6399049852
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the changes look sensible. That being said, I can still produce errors (though of a different kind, the one I originally found is arguably solved by removing the custom 30s timeout) when running `nix-build --check` on this test on my laptop.

New test failures
```
checking outputs of '/nix/store/3g8yj4qgjb2l36c9zlkq8qylbaf7k6li-container-test-run-nspawn-interactive.drv'...
Machine state will be reset. To keep it, pass --keep-machine-state
start all VLans
(finished: start all VLans, in 0.00 seconds)
Initializing machine ID from random generator.
Test will time out and terminate in 3600.0 seconds
run the VM test script
additionally exposed symbols:
    machine,
    ,
    start_all, test_script, machines, machines_qemu, machines_nspawn, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, BaseMachine, QemuMachine, NspawnMachine, t, debug, dump_machine_ssh
Failed creating new xdo instance.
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
start all VLans
(finished: start all VLans, in 0.00 seconds)
machine: deleting machine state directory /build/vm-state-machine
machine: if you want to keep the machine state, pass --keep-machine-state
machine: systemd-nspawn running (pid 50)
machine: Waiting for journal at /build/vm-state-machine/var/log/journal...
machine: waiting for the X11 server
subtest: type through the viewer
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
machine # [133983.260751] machine systemd-journald[58]: Journal started
machine # [133983.260787] machine systemd-journald[58]: Runtime Journal (/run/log/journal/0327f89a59114d899cbfbddc96e7b9d9) is 8M, max 797.9M, 789.9M free.
machine # [133983.275104] machine systemd[1]: Finished Apply Kernel Variables.
machine # [133983.286137] machine systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
machine # [133983.298603] machine systemd[1]: Starting Flush Journal to Persistent Storage...
machine # [133983.299052] machine systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [133983.308459] machine systemd-journald[58]: Time spent on flushing to /var/log/journal/0327f89a59114d899cbfbddc96e7b9d9 is 651us for 6 entries.
machine # [133983.308459] machine systemd-journald[58]: System Journal (/var/log/journal/0327f89a59114d899cbfbddc96e7b9d9) is 512B, max 4G, 3.9G free.
machine # [133983.318632] machine systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [133983.319028] machine systemd[1]: Reached target Preparation for Local File Systems.
machine # [133983.319108] machine systemd[1]: Rule-based Manager for Device Events and Files skipped, unmet condition check ConditionPathIsReadWrite=/sys
machine # [133983.320227] machine systemd[1]: Finished Flush Journal to Persistent Storage.
machine # [133983.324253] machine systemd[1]: Finished Firewall.
machine # [133984.262465] machine systemd[1]: Mounting /run/wrappers...
machine # [133984.285165] machine systemd[1]: Mounted /run/wrappers.
machine # [133984.285559] machine systemd[1]: Reached target Local File Systems.
machine # [133984.286036] machine systemd[1]: Listening on Boot Loader Control Service Socket.
machine # [133984.286496] machine systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [133984.286515] machine systemd[1]: Update Boot Loader Random Seed skipped, unmet condition check ConditionVirtualization=!container
machine # [133984.286905] machine systemd[1]: Starting Save Transient machine-id to Disk...
machine # [133984.287220] machine systemd[1]: Starting Create System Files and Directories...
machine # [133984.302065] machine systemd-tmpfiles[162]: Cannot set file attributes for '/var/empty', value=0x00000010, mask=0x00000010, ignoring: Operation not permitted
machine # [133984.302172] machine systemd-tmpfiles[162]: fchmod() of /var/log/journal failed: Operation not permitted
machine # [133984.302251] machine systemd-tmpfiles[162]: fchmod() of /var/log/journal/0327f89a59114d899cbfbddc96e7b9d9 failed: Operation not permitted
machine # [133984.302351] machine systemd-tmpfiles[162]: fchmod() of /run/log/journal failed: Operation not permitted
machine # [133984.304608] machine suid-sgid-wrappers-start[169]: chmod: changing permissions of '/run/wrappers/wrappers.rcNeKeIw4Y/chsh': Operation not permitted
machine # [133984.310597] machine systemd[1]: suid-sgid-wrappers.service: Main process exited, code=exited, status=1/FAILURE
machine # [133984.310646] machine systemd[1]: suid-sgid-wrappers.service: Failed to read pids.max for control group /system.slice/suid-sgid-wrappers.service, ignoring: No data available
machine # [133984.310676] machine systemd[1]: suid-sgid-wrappers.service: Failed to read pids.max for control group /system.slice/suid-sgid-wrappers.service, ignoring: No data available
machine # [133984.310694] machine systemd[1]: suid-sgid-wrappers.service: Failed with result 'exit-code'.
machine # [133984.310820] machine systemd[1]: Failed to start Create SUID/SGID Wrappers.
machine # [133984.311139] machine systemd[1]: Finished Create System Files and Directories.
machine # [133984.327747] machine systemd[1]: Starting Rebuild Journal Catalog...
machine # [133984.328465] machine systemd[1]: Starting Record System Boot/Shutdown in UTMP...
machine # [133984.349709] machine systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
machine # [133984.350931] machine systemd[1]: Finished Save Transient machine-id to Disk.
machine # [133984.351147] machine systemd[1]: Finished Rebuild Journal Catalog.
machine # [133984.354075] machine systemd[1]: Starting Update is Completed...
machine # [133984.361160] machine systemd[1]: Finished Record System Boot/Shutdown in UTMP.
machine # [133984.365510] machine systemd[1]: Finished Update is Completed.
machine # [133984.365626] machine systemd[1]: Reached target System Initialization.
machine # [133984.365671] machine systemd[1]: Discard unused filesystem blocks once a week skipped, unmet condition check ConditionVirtualization=!container
machine # [133984.365688] machine systemd[1]: Started Daily Cleanup of Temporary Directories.
machine # [133984.365699] machine systemd[1]: Reached target Timer Units.
machine # [133984.365767] machine systemd[1]: Listening on D-Bus System Message Bus Socket.
machine # [133984.366911] machine systemd[1]: Listening on Authorization Manager Agent Helper.
machine # [133984.366984] machine systemd[1]: Listening on Virtual Machine and Container Registration Service Socket.
machine # [133984.366995] machine systemd[1]: Reached target Socket Units.
machine # [133984.367033] machine systemd[1]: Reached target Basic System.
machine # [133984.368328] machine systemd[1]: Starting Import lastlog data into lastlog2 database...
machine # [133984.369040] machine systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [133984.369581] machine systemd[1]: Starting resolvconf update...
machine # [133984.379487] machine systemd[1]: Finished Import lastlog data into lastlog2 database.
machine # [133984.398944] machine systemd[1]: nscd.service: Failed to read pids.max for control group /system.slice/nscd.service, ignoring: No data available
machine # [133984.398970] machine systemd[1]: nscd.service: Deactivated successfully.
machine # [133984.399086] machine systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [133984.400683] machine systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [133984.405059] machine resolvconf-start[236]: setfacl: /run/resolvconf: Operation not supported
machine # [133984.405059] machine resolvconf-start[236]: setfacl: /run/resolvconf/keys: Operation not supported
machine # [133984.405563] machine systemd[1]: resolvconf.service: Main process exited, code=exited, status=1/FAILURE
machine # [133984.405606] machine systemd[1]: resolvconf.service: Failed to read pids.max for control group /system.slice/resolvconf.service, ignoring: No data available
machine # [133984.405626] machine systemd[1]: resolvconf.service: Failed to read pids.max for control group /system.slice/resolvconf.service, ignoring: No data available
machine # [133984.405639] machine systemd[1]: resolvconf.service: Failed with result 'exit-code'.
machine # [133984.409122] machine systemd[1]: Failed to start resolvconf update.
machine # [133984.409266] machine systemd[1]: Reached target Preparation for Network.
machine # [133984.409845] machine systemd[1]: Starting Extra networking commands....
machine # [133984.437544] machine systemd[1]: Finished Extra networking commands..
machine # [133984.437912] machine systemd[1]: Reached target Network.
machine # [133984.514759] machine nsncd[229]: Oct 25 13:32:32.596 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
machine # [133984.514823] machine systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [133984.514937] machine systemd[1]: Reached target Host and Network Name Lookups.
machine # [133984.514986] machine systemd[1]: Reached target User and Group Name Lookups.
machine # [133984.516130] machine systemd[1]: Starting Accounts Service...
machine # [133984.517087] machine systemd[1]: Starting User Login Management...
machine # [133984.517763] machine systemd[1]: Starting Permit User Sessions...
machine # [133984.528561] machine systemd[1]: Finished Permit User Sessions.
machine # [133984.529425] machine systemd[1]: Started Console Getty.
machine # [133984.529451] machine systemd[1]: Reached target Login Prompts.
machine # [133985.310240] machine systemd-logind[297]: New seat seat0.
machine # [133985.310892] machine systemd[1]: Starting D-Bus System Message Bus...
machine # [133985.311012] machine systemd[1]: Started User Login Management.
machine # [133985.311523] machine systemd[1]: Starting Display Manager...
machine # [133985.312051] machine systemd[1]: Starting linger-users.service...
machine # [133985.321539] machine systemd[1]: linger-users.service: Failed to read pids.max for control group /system.slice/linger-users.service, ignoring: No data available
machine # [133985.321560] machine systemd[1]: linger-users.service: Failed to read pids.max for control group /system.slice/linger-users.service, ignoring: No data available
machine # [133985.321575] machine systemd[1]: linger-users.service: Deactivated successfully.
machine # [133985.321669] machine systemd[1]: Finished linger-users.service.
machine # [133985.321790] machine systemd[1]: Reached target Multi-User System.
machine # [133985.550171] machine dbus-broker-launch[308]: Looking up NSS user entry for 'systemd-timesync'...
machine # [133985.550573] machine dbus-broker-launch[308]: NSS returned no entry for 'systemd-timesync'
machine # [133985.550573] machine dbus-broker-launch[308]: Invalid user-name in /nix/store/bcbd7a7893nfqdapssmpfn9x761hv5rr-system-path/share/dbus-1/system.d/org.freedesktop.timesync1.conf +16: user="systemd-timesync"
machine # [133985.550895] machine dbus-broker-launch[308]: Ignoring duplicate name 'org.freedesktop.Accounts' in service file '/nix/store/i7cjjw67sp69srs0rz7mwh0bv4f9d4r4-accountsservice-26.27.3/share/dbus-1/system-services/org.freedesktop.Accounts.service'
machine # [133985.550917] machine dbus-broker-launch[308]: Ignoring duplicate name 'org.freedesktop.PolicyKit1' in service file '/nix/store/grzwvihb641bhhbkw21jm92iq35jxm83-polkit-127/share/dbus-1/system-services/org.freedesktop.PolicyKit1.service'
machine # [133985.551108] machine systemd[1]: Started D-Bus System Message Bus.
machine # [133985.555617] machine dbus-broker-launch[308]: Ready
machine # [133985.659509] machine accounts-daemon[296]: Unable to open /etc/tcb: No such file or directory
machine # [133985.659834] machine dbus-broker-launch[308]: Activation request for 'org.freedesktop.home1' failed: The systemd unit 'dbus-org.freedesktop.home1.service' could not be found.
machine # [133985.659903] machine accounts-daemon[296]: couldn't list homed users: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Could not activate remote peer 'org.freedesktop.home1': activation request failed: unknown unit
machine # [133985.662935] machine systemd[1]: Starting Authorization Manager...
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
machine # [133986.885022] machine polkitd[326]: Started polkitd version 127
machine # [133986.887410] machine systemd[1]: Started Authorization Manager.
machine # [133986.887808] machine accounts-daemon[296]: started daemon version 26.27.3
machine # [133986.887953] machine systemd[1]: Started Accounts Service.
machine # [133986.889639] machine systemd[1]: Started Display Manager.
machine # [133986.889842] machine systemd[1]: Reached target Graphical Interface.
machine # [133986.889930] machine systemd[1]: Startup finished in 3.849s.
machine # [133987.034909] machine accounts-daemon[296]: Unable to open /etc/tcb: No such file or directory
machine # [133987.035588] machine accounts-daemon[296]: couldn't list homed users: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Could not activate remote peer 'org.freedesktop.home1': activation request failed: unknown unit
machine # [133987.041470] machine systemd-logind[297]: New session 'c1' of user 'lightdm' with class 'greeter' and type 'x11'.
machine # [133987.041859] machine systemd[1]: Created slice Slice /user/78.
machine # [133987.042275] machine systemd[1]: Starting User Runtime Directory /run/user/78...
machine # [133987.064136] machine systemd[1]: Finished User Runtime Directory /run/user/78.
machine # [133987.065046] machine systemd[1]: Starting User Manager for UID 78...
machine # [133987.073557] machine (systemd)[379]: pam_unix(systemd-user:account): helper binary execve failed: No such file or directory
machine # [133987.073703] machine (systemd)[378]: PAM PAM failed: Authentication service cannot retrieve authentication info
machine # [133987.073878] machine (systemd)[378]: user@78.service: Failed to set up PAM session: Operation not permitted
machine # [133987.073897] machine (systemd)[378]: user@78.service: Failed at step PAM spawning /nix/store/6qqq5prql4952z0wfm5ymjfr7cx4ab7z-systemd-262/lib/systemd/systemd: Operation not permitted
machine # [133987.074525] machine systemd[1]: user@78.service: Main process exited, code=exited, status=224/PAM
machine # [133987.074538] machine systemd[1]: user@78.service: Failed to read pids.max for control group /user.slice/user-78.slice/user@78.service, ignoring: No data available
machine # [133987.074589] machine systemd[1]: user@78.service: Failed to read pids.max for control group /user.slice/user-78.slice/user@78.service, ignoring: No data available
machine # [133987.074610] machine systemd[1]: user@78.service: Failed with result 'exit-code'.
machine # [133987.074800] machine systemd[1]: Failed to start User Manager for UID 78.
machine # [133987.075289] machine systemd[1]: Started Session c1 of User lightdm.
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
Authorization required, but no authorization protocol specified

xwininfo: error: unable to open display ":0.0"
^Cerror: interrupted by the user

```
I'm a bit surprised by this as I don't see where display :0.0 is supposed to be coming from tbh.
