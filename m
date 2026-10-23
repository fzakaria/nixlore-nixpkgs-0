From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nspawn-interactive: fix ty check failure
Date: Fri, 23 Oct 2026 07:39:36 +0000
Message-ID: <577562.c6359992495@nixpkgs.nixlore.dev>
In-Reply-To: <577562@nixpkgs.nixlore.dev>
References: <577562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577562#issuecomment-6359992495
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change itself looks good, but I fear we just might've added a flaky test:

build log
```
run the VM test script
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
machine # [10313.903746] machine systemd-journald[58]: Journal started
machine # [10313.903811] machine systemd-journald[58]: Runtime Journal (/run/log/journal/e8b8e926235c416584863c0323c7facb) is 8M, max 797.9M, 789.9M free.
machine # [10313.916338] machine systemd[1]: Finished Apply Kernel Variables.
machine # [10313.927131] machine systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
machine # [10313.938203] machine systemd[1]: Starting Flush Journal to Persistent Storage...
machine # [10313.938568] machine systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [10313.949818] machine systemd-journald[58]: Time spent on flushing to /var/log/journal/e8b8e926235c416584863c0323c7facb is 625us for 6 entries.
machine # [10313.949818] machine systemd-journald[58]: System Journal (/var/log/journal/e8b8e926235c416584863c0323c7facb) is 512B, max 4G, 3.9G free.
machine # [10313.959585] machine systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [10313.959933] machine systemd[1]: Reached target Preparation for Local File Systems.
machine # [10313.959997] machine systemd[1]: Rule-based Manager for Device Events and Files skipped, unmet condition check ConditionPathIsReadWrite=/sys
machine # [10313.961727] machine systemd[1]: Finished Flush Journal to Persistent Storage.
machine # [10313.969621] machine systemd[1]: Finished Firewall.
machine # [10314.916223] machine systemd[1]: Mounting /run/wrappers...
machine # [10314.962108] machine systemd[1]: Mounted /run/wrappers.
machine # [10314.962509] machine systemd[1]: Reached target Local File Systems.
machine # [10314.963481] machine systemd[1]: Listening on Boot Loader Control Service Socket.
machine # [10314.963960] machine systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [10314.963976] machine systemd[1]: Update Boot Loader Random Seed skipped, unmet condition check ConditionVirtualization=!container
machine # [10314.964326] machine systemd[1]: Starting Save Transient machine-id to Disk...
machine # [10314.964613] machine systemd[1]: Starting Create System Files and Directories...
machine # [10314.988531] machine systemd-tmpfiles[162]: Cannot set file attributes for '/var/empty', value=0x00000010, mask=0x00000010, ignoring: Operation not permitted
machine # [10314.988681] machine systemd-tmpfiles[162]: fchmod() of /var/log/journal failed: Operation not permitted
machine # [10314.988785] machine systemd-tmpfiles[162]: fchmod() of /var/log/journal/e8b8e926235c416584863c0323c7facb failed: Operation not permitted
machine # [10314.988968] machine systemd-tmpfiles[162]: fchmod() of /run/log/journal failed: Operation not permitted
machine # [10314.991181] machine suid-sgid-wrappers-start[169]: chmod: changing permissions of '/run/wrappers/wrappers.E2E81GLL7Q/chsh': Operation not permitted
machine # [10314.996028] machine systemd[1]: suid-sgid-wrappers.service: Main process exited, code=exited, status=1/FAILURE
machine # [10314.996084] machine systemd[1]: suid-sgid-wrappers.service: Failed to read pids.max for control group /system.slice/suid-sgid-wrappers.service, ignoring: No data available
machine # [10314.996104] machine systemd[1]: suid-sgid-wrappers.service: Failed to read pids.max for control group /system.slice/suid-sgid-wrappers.service, ignoring: No data available
machine # [10314.996121] machine systemd[1]: suid-sgid-wrappers.service: Failed with result 'exit-code'.
machine # [10314.996215] machine systemd[1]: Failed to start Create SUID/SGID Wrappers.
machine # [10314.996398] machine systemd[1]: Finished Create System Files and Directories.
machine # [10315.008734] machine systemd[1]: Starting Rebuild Journal Catalog...
machine # [10315.009152] machine systemd[1]: Starting Record System Boot/Shutdown in UTMP...
machine # [10315.019730] machine systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
machine # [10315.023270] machine systemd[1]: Finished Save Transient machine-id to Disk.
machine # [10315.029231] machine systemd[1]: Finished Record System Boot/Shutdown in UTMP.
machine # [10315.037048] machine systemd[1]: Finished Rebuild Journal Catalog.
machine # [10315.037578] machine systemd[1]: Starting Update is Completed...
machine # [10315.042779] machine systemd[1]: Finished Update is Completed.
machine # [10315.042872] machine systemd[1]: Reached target System Initialization.
machine # [10315.042912] machine systemd[1]: Discard unused filesystem blocks once a week skipped, unmet condition check ConditionVirtualization=!container
machine # [10315.042938] machine systemd[1]: Started Daily Cleanup of Temporary Directories.
machine # [10315.042951] machine systemd[1]: Reached target Timer Units.
machine # [10315.043012] machine systemd[1]: Listening on D-Bus System Message Bus Socket.
machine # [10315.043801] machine systemd[1]: Listening on Authorization Manager Agent Helper.
machine # [10315.043860] machine systemd[1]: Listening on Virtual Machine and Container Registration Service Socket.
machine # [10315.043871] machine systemd[1]: Reached target Socket Units.
machine # [10315.043891] machine systemd[1]: Reached target Basic System.
machine # [10315.044497] machine systemd[1]: Starting Import lastlog data into lastlog2 database...
machine # [10315.045061] machine systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [10315.045419] machine systemd[1]: Starting resolvconf update...
machine # [10315.056111] machine systemd[1]: Finished Import lastlog data into lastlog2 database.
machine # [10315.073747] machine systemd[1]: nscd.service: Failed to read pids.max for control group /system.slice/nscd.service, ignoring: No data available
machine # [10315.073771] machine systemd[1]: nscd.service: Deactivated successfully.
machine # [10315.073852] machine systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [10315.074991] machine systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [10315.081600] machine resolvconf-start[236]: setfacl: /run/resolvconf: Operation not supported
machine # [10315.081600] machine resolvconf-start[236]: setfacl: /run/resolvconf/keys: Operation not supported
machine # [10315.082026] machine systemd[1]: resolvconf.service: Main process exited, code=exited, status=1/FAILURE
machine # [10315.082054] machine systemd[1]: resolvconf.service: Failed to read pids.max for control group /system.slice/resolvconf.service, ignoring: No data available
machine # [10315.082074] machine systemd[1]: resolvconf.service: Failed to read pids.max for control group /system.slice/resolvconf.service, ignoring: No data available
machine # [10315.082084] machine systemd[1]: resolvconf.service: Failed with result 'exit-code'.
machine # [10315.088181] machine systemd[1]: Failed to start resolvconf update.
machine # [10315.088340] machine systemd[1]: Reached target Preparation for Network.
machine # [10315.088891] machine systemd[1]: Starting Extra networking commands....
machine # [10315.120603] machine systemd[1]: Finished Extra networking commands..
machine # [10315.120704] machine systemd[1]: Reached target Network.
machine # [10315.205160] machine nsncd[226]: Oct 23 07:37:26.290 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
machine # [10315.205219] machine systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [10315.205274] machine systemd[1]: Reached target Host and Network Name Lookups.
machine # [10315.205308] machine systemd[1]: Reached target User and Group Name Lookups.
machine # [10315.205877] machine systemd[1]: Starting Accounts Service...
machine # [10315.206420] machine systemd[1]: Starting User Login Management...
machine # [10315.206789] machine systemd[1]: Starting Permit User Sessions...
machine # [10315.220474] machine systemd[1]: Finished Permit User Sessions.
machine # [10315.221287] machine systemd[1]: Started Console Getty.
machine # [10315.221312] machine systemd[1]: Reached target Login Prompts.
machine # [10315.901371] machine systemd-logind[297]: New seat seat0.
machine # [10315.901657] machine systemd[1]: Starting D-Bus System Message Bus...
machine # [10315.901821] machine systemd[1]: Started User Login Management.
machine # [10315.902481] machine systemd[1]: Starting Display Manager...
machine # [10315.902971] machine systemd[1]: Starting linger-users.service...
machine # [10315.916592] machine systemd[1]: linger-users.service: Failed to read pids.max for control group /system.slice/linger-users.service, ignoring: No data available
machine # [10315.916616] machine systemd[1]: linger-users.service: Failed to read pids.max for control group /system.slice/linger-users.service, ignoring: No data available
machine # [10315.916630] machine systemd[1]: linger-users.service: Deactivated successfully.
machine # [10315.916729] machine systemd[1]: Finished linger-users.service.
machine # [10315.917555] machine systemd[1]: Reached target Multi-User System.
machine # [10316.150673] machine dbus-broker-launch[308]: Looking up NSS user entry for 'systemd-timesync'...
machine # [10316.153562] machine dbus-broker-launch[308]: NSS returned no entry for 'systemd-timesync'
machine # [10316.153562] machine dbus-broker-launch[308]: Invalid user-name in /nix/store/7s938jxnxyjngqr2kxkaxrzflrgi28k7-system-path/share/dbus-1/system.d/org.freedesktop.timesync1.conf +16: user="systemd-timesync"
machine # [10316.155123] machine dbus-broker-launch[308]: Ignoring duplicate name 'org.freedesktop.Accounts' in service file '/nix/store/i7cjjw67sp69srs0rz7mwh0bv4f9d4r4-accountsservice-26.27.3/share/dbus-1/system-services/org.freedesktop.Accounts.service'
machine # [10316.155148] machine dbus-broker-launch[308]: Ignoring duplicate name 'org.freedesktop.PolicyKit1' in service file '/nix/store/grzwvihb641bhhbkw21jm92iq35jxm83-polkit-127/share/dbus-1/system-services/org.freedesktop.PolicyKit1.service'
machine # [10316.155327] machine systemd[1]: Started D-Bus System Message Bus.
machine # [10316.163891] machine dbus-broker-launch[308]: Ready
machine # [10316.221806] machine accounts-daemon[296]: Unable to open /etc/tcb: No such file or directory
machine # [10316.222330] machine dbus-broker-launch[308]: Activation request for 'org.freedesktop.home1' failed: The systemd unit 'dbus-org.freedesktop.home1.service' could not be found.
machine # [10316.222456] machine accounts-daemon[296]: couldn't list homed users: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Could not activate remote peer 'org.freedesktop.home1': activation request failed: unknown unit
machine # [10316.225058] machine systemd[1]: Starting Authorization Manager...
machine # [10317.393969] machine polkitd[326]: Started polkitd version 127
machine # [10317.398137] machine systemd[1]: Started Authorization Manager.
machine # [10317.398568] machine accounts-daemon[296]: started daemon version 26.27.3
machine # [10317.398663] machine systemd[1]: Started Accounts Service.
machine # [10317.401305] machine systemd[1]: Started Display Manager.
machine # [10317.401489] machine systemd[1]: Reached target Graphical Interface.
machine # [10317.401603] machine systemd[1]: Startup finished in 3.753s.
machine # [10317.559378] machine accounts-daemon[296]: Unable to open /etc/tcb: No such file or directory
machine # [10317.559868] machine accounts-daemon[296]: couldn't list homed users: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Could not activate remote peer 'org.freedesktop.home1': activation request failed: unknown unit
machine # [10317.568966] machine systemd-logind[297]: New session 'c1' of user 'lightdm' with class 'greeter' and type 'x11'.
machine # [10317.569381] machine systemd[1]: Created slice Slice /user/78.
machine # [10317.569803] machine systemd[1]: Starting User Runtime Directory /run/user/78...
machine # [10317.601461] machine systemd[1]: Finished User Runtime Directory /run/user/78.
machine # [10317.602326] machine systemd[1]: Starting User Manager for UID 78...
machine # [10317.612142] machine (systemd)[379]: pam_unix(systemd-user:account): helper binary execve failed: No such file or directory
machine # [10317.612303] machine (systemd)[378]: PAM PAM failed: Authentication service cannot retrieve authentication info
machine # [10317.612503] machine (systemd)[378]: user@78.service: Failed to set up PAM session: Operation not permitted
machine # [10317.612525] machine (systemd)[378]: user@78.service: Failed at step PAM spawning /nix/store/6qqq5prql4952z0wfm5ymjfr7cx4ab7z-systemd-262/lib/systemd/systemd: Operation not permitted
machine # [10317.612855] machine systemd[1]: user@78.service: Main process exited, code=exited, status=224/PAM
machine # [10317.612865] machine systemd[1]: user@78.service: Failed to read pids.max for control group /user.slice/user-78.slice/user@78.service, ignoring: No data available
machine # [10317.612897] machine systemd[1]: user@78.service: Failed to read pids.max for control group /user.slice/user-78.slice/user@78.service, ignoring: No data available
machine # [10317.612917] machine systemd[1]: user@78.service: Failed with result 'exit-code'.
machine # [10317.613041] machine systemd[1]: Failed to start User Manager for UID 78.
machine # [10317.613602] machine systemd[1]: Started Session c1 of User lightdm.
!!! Test "type through the viewer" failed with error: "Command '['/nix/store/4l2ilz3n3n0lzbdx0hb4ymrf02jyvf51-xdotool-4.20260303.1/bin/xdotool', 'search', '--sync', '--onlyvisible', '--name', 'machine \\(nspawn\\)']' timed out after 30 seconds"
cleanup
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

```
