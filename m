From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synology-drive-client: test added
Date: Mon, 02 Feb 2026 10:06:54 +0000
Message-ID: <480057.c3834152887@nixpkgs.nixlore.dev>
In-Reply-To: <480057@nixpkgs.nixlore.dev>
References: <480057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480057#issuecomment-3834152887
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback @SuperSandro2000 .

I have now created a test with `xvfb-run` and with it I can check one of the two processes.
It starts the synology-drive-connect process, but the synology-drive-ui process does not seem to start. Not sure why. It does start in the test in this PR.

(Edit: I pushed the new test to this PR as well)

Running the test, it produces this output:

 nix-build -A synology-drive-client.tests.client
this derivation will be built:
  /nix/store/lw71p7p9m4kivsawv2ffv0rcpr0qlpda-synology-drive-client-gui-test.drv
building '/nix/store/lw71p7p9m4kivsawv2ffv0rcpr0qlpda-synology-drive-client-gui-test.drv'...
Starting Synology Drive...
debug.message: Cannot find path by key "user_cloud_station_app_path"
debug.message: Cannot find path by key "user_cloud_station_data_path"
debug.message: Cannot find path by key "user_cloud_station_working_dir_path"
debug.message: Cannot find path by key "user_cloud_station_drive_ui_path"
QObject::connect: Incompatible sender/receiver arguments
        GlobalConnecter::sigTriggerSyncNodeLocking(quint64) --> DaemonManager::slotIssueSyncNodeLockingEvent(uint64_t)
QObject::connect: Incompatible sender/receiver arguments
        GlobalConnecter::sigTriggerRescan(quint64) --> DaemonManager::slotIssueRescanEvent(uint64_t)
QObject::connect: Incompatible sender/receiver arguments
        GlobalConnecter::sigTriggerThreeWayMerge(quint64) --> DaemonManager::slotIssueThreeWayMergeEvent(uint64_t)
QObject::connect: Incompatible sender/receiver arguments
        GlobalConnecter::sigTriggerMacOdsReindex(quint64) --> DaemonManager::slotIssueMacOdsBackgroundReindexEvent(uint64_t)
Checking synology sub-processes...
Error: synology sub-processes not found.
nixbld        33       1  0 09:59 ?        00:00:00 /build/.SynologyDrive/SynologyDrive.app/bin/cloud-drive-connect --log_folder log --info_folder . --log_level /build/.SynologyDrive/SynologyDrive.app/log_template/syncfolder_c.debug


For comparison, the output of the test via this PR is this

machine: (finished: waiting for the X11 server, in 9.64 seconds)
machine: must succeed: systemctl --user -M alice@ start synology-drive
machine # [    8.966893] systemd[1]: Started [systemd-run] systemd-stdio-bridge "-punix:path=\${XDG_RUNTIME_DIR}/bus".
machine # [    9.015147] (o-bridge)[941]: pam_unix(login:session): session opened for user alice(uid=1000) by (uid=0)
machine # [    9.052607] systemd[1]: Started Session 3 of User alice.
machine # [    9.087071] systemd[894]: Created slice User Core Session Slice.
machine # [    9.090122] systemd[894]: Starting D-Bus User Message Bus...
machine # [    9.116718] systemd[894]: Started D-Bus User Message Bus.
machine # [    9.122448] dbus-daemon[944]: [session uid=1000 pid=944] Successfully activated service 'org.freedesktop.systemd1'
machine # [    9.129902] systemd[894]: Started Synology Drive Client.
machine # [    9.143623] systemd[1]: run-p940-i1240.service: Deactivated successfully.
machine: (finished: must succeed: systemctl --user -M alice@ start synology-drive, in 0.23 seconds)
machine: must succeed: sleep 10
machine # [    9.147461] (sd-pam)[943]: pam_unix(login:session): session closed for user alice
machine # [    9.166100] systemd[1]: session-3.scope: Deactivated successfully.
machine # [    9.186469] dhcpcd[745]: eth0: soliciting an IPv6 router
machine # [    9.188238] dhcpcd[745]: eth0: Router Advertisement from fe80::2
machine # [    9.190142] dhcpcd[745]: eth0: adding address fec0::5054:ff:fe12:3456/64
machine # [    9.191484] dhcpcd[745]: eth0: adding route to fec0::/64
machine # [    9.193491] dhcpcd[745]: eth0: adding default route via fe80::2
machine # [    9.344505] synology-drive[953]: debug.message: Cannot find path by key "user_cloud_station_app_path"
machine # [    9.346639] synology-drive[953]: debug.message: Cannot find path by key "user_cloud_station_data_path"
machine # [    9.348415] synology-drive[953]: debug.message: Cannot find path by key "user_cloud_station_working_dir_path"
machine # [    9.350273] synology-drive[953]: debug.message: Cannot find path by key "user_cloud_station_drive_ui_path"
machine # [    9.507245] xsession[925]: IceWM: Warning: Could not load font "Sans Mono:monospace:size=12DejaVu Sans:size=12:lang=en-us".
machine # [   13.677977] synology-drive[965]: QObject::connect: Incompatible sender/receiver arguments
machine # [   13.679756] synology-drive[965]:         GlobalConnecter::sigTriggerSyncNodeLocking(quint64) --> DaemonManager::slotIssueSyncNodeLockingEvent(uint64_t)
machine # [   13.681890] synology-drive[965]: QObject::connect: Incompatible sender/receiver arguments
machine # [   13.683445] synology-drive[965]:         GlobalConnecter::sigTriggerRescan(quint64) --> DaemonManager::slotIssueRescanEvent(uint64_t)
machine # [   13.685570] synology-drive[965]: QObject::connect: Incompatible sender/receiver arguments
machine # [   13.686893] synology-drive[965]:         GlobalConnecter::sigTriggerThreeWayMerge(quint64) --> DaemonManager::slotIssueThreeWayMergeEvent(uint64_t)
machine # [   13.688929] synology-drive[965]: QObject::connect: Incompatible sender/receiver arguments
machine # [   13.690249] synology-drive[965]:         GlobalConnecter::sigTriggerMacOdsReindex(quint64) --> DaemonManager::slotIssueMacOdsBackgroundReindexEvent(uint64_t)
machine # [   14.008921] dhcpcd[745]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [   14.010569] dhcpcd[745]: eth0: adding route to 10.0.2.0/24
machine # [   14.012199] dhcpcd[745]: eth0: adding default route via 10.0.2.2
machine # [   14.280803] systemd[1]: Started DHCP Client.
machine # [   14.284912] systemd[1]: Reached target Multi-User System.
machine # [   14.287317] systemd[1]: Reached target Graphical Interface.
machine # [   14.288991] systemd[1]: Startup finished in 2.521s (kernel) + 11.765s (userspace) = 14.286s.
machine # [   14.311883] synology-drive[1024]: sh: line 1: /bin/cat: No such file or directory
machine # [   14.313993] synology-drive[1022]: sh: line 1: awk: command not found
machine # [   14.315605] synology-drive[1025]: sh: line 1: /usr/bin/awk: No such file or directory
machine # [   14.317950] synology-drive[1021]: sh: line 1: /sbin/udevadm: No such file or directory
machine # [   14.328075] synology-drive[1027]: sh: line 1: /sbin/ifconfig: No such file or directory
machine # [   14.329958] synology-drive[1028]: sh: line 1: awk: command not found
machine # [   14.619111] synology-drive[965]: QString::arg: Argument missing: Keep your files always in sync between your Synology NAS and computer, Synology Drive Client
machine: (finished: must succeed: sleep 10, in 10.05 seconds)
machine: waiting for success: pgrep -u alice -f cloud-drive-ui
machine: (finished: waiting for success: pgrep -u alice -f cloud-drive-ui, in 0.05 seconds)
machine: waiting for success: pgrep -u alice -f cloud-drive-connect
machine: (finished: waiting for success: pgrep -u alice -f cloud-drive-connect, in 0.03 seconds)
