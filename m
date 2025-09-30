From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/switch: can't switch system using root account after #442756
Date: Tue, 30 Sep 2025 07:29:24 +0000
Message-ID: <447360.c3350388803@nixpkgs.nixlore.dev>
In-Reply-To: <447360@nixpkgs.nixlore.dev>
References: <447360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447360#issuecomment-3350388803
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this is happening because something other than switch-to-configuration-ng reexecutes systemd while switch-to-configuration-ng is trying to reload nixos-activation.service.

@wrvsrx Could you please show the journald logs when the bug happens?

Or if it contains private information, check if there are more lines that contain `Reexecuting.` than the number of users for which switch-to-configuration-ng says `reloading user units for`. For example, on my system, I only have root logged-in, and I can see that switch-to-configuration-ng tries to reexecute systemd for root once, as expected. I'm wondering if on your system, there are more `Reexecuting.` lines for root.

```
Sep 30 09:26:06 server sshd-session[4158942]: Accepted publickey for root from 140.77.181.210 port 35828 ssh2: ED25519 SHA256:vWNyxOm9DCFLj3OrQLSEFsbAhOhUJnHtCAaHz7eo+eg
Sep 30 09:26:06 server sshd-session[4158942]: pam_unix(sshd:session): session opened for user root(uid=0) by (uid=0)
Sep 30 09:26:06 server systemd-logind[526]: New session 1640 of user root.
Sep 30 09:26:06 server systemd[1]: Started Session 1640 of User root.
Sep 30 09:26:06 server systemd[1]: Starting [systemd-run] /nix/store/0xhvyilrd0r96gjl7l0zal8m7d9h4ldi-nixos-system-server-25.11.20250928.e9f00bd/bin/switch-to-configuration test...
Sep 30 09:26:06 server systemd[1]: Started [systemd-run] /nix/store/0xhvyilrd0r96gjl7l0zal8m7d9h4ldi-nixos-system-server-25.11.20250928.e9f00bd/bin/switch-to-configuration test.
Sep 30 09:26:06 server nixos[4158950]: switching to system configuration /nix/store/0xhvyilrd0r96gjl7l0zal8m7d9h4ldi-nixos-system-server-25.11.20250928.e9f00bd
Sep 30 09:26:06 server systemd[1]: Stopped target Remote File Systems.
Sep 30 09:26:06 server systemd[1]: Stopped target Local File Systems.
Sep 30 09:26:07 server systemd[1]: Reload requested from client PID 4158950 ('.switch-to-conf') (unit nixos-rebuild-switch-to-configuration.service)...
Sep 30 09:26:07 server systemd[1]: Reloading...
Sep 30 09:26:07 server systemd-timesyncd[3820704]: Contacted time server 45.140.164.53:123 (0.nixos.pool.ntp.org).
Sep 30 09:26:07 server systemd[1]: Reloading finished in 413 ms.
Sep 30 09:26:07 server systemd[1]: system.slice: A process of this unit has been killed by the OOM killer.
Sep 30 09:26:07 server systemd[969534]: Reexecution requested from client PID 4159027 ('switch-to-confi')...
Sep 30 09:26:07 server systemd[969534]: Reexecuting.
Sep 30 09:26:08 server dbus-daemon[1152495]: [session uid=0 pid=1152495] Successfully activated service 'org.freedesktop.systemd1'
Sep 30 09:26:08 server systemd[969534]: Run user-specific NixOS activation was skipped because of an unmet condition check (ConditionUser=!@system).
Sep 30 09:26:08 server systemd[1]: Stopped target Reactivate sysinit units.
Sep 30 09:26:08 server systemd[1]: Stopping Reactivate sysinit units...
Sep 30 09:26:08 server systemd[1]: Reached target Reactivate sysinit units.
Sep 30 09:26:08 server systemd[1]: Reached target Remote File Systems.
Sep 30 09:26:08 server systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
Sep 30 09:26:08 server systemd[1]: Reached target Local File Systems.
Sep 30 09:26:08 server systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
Sep 30 09:26:08 server systemd[1]: Starting Load Kernel Module efi_pstore...
Sep 30 09:26:08 server systemd[1]: Starting Create SUID/SGID Wrappers...
Sep 30 09:26:08 server systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
Sep 30 09:26:08 server systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876>
Sep 30 09:26:08 server systemd[1]: Rebuild Journal Catalog was skipped because of an unmet condition check (ConditionNeedsUpdate=/var).
Sep 30 09:26:08 server systemd[1]: Save Transient machine-id to Disk was skipped because of an unmet condition check (ConditionPathIsMountPoint=/etc/machine-id).
Sep 30 09:26:08 server systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
Sep 30 09:26:08 server systemd[1]: TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
Sep 30 09:26:08 server systemd[1]: Update is Completed was skipped because no trigger condition checks were met.
Sep 30 09:26:08 server systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
Sep 30 09:26:08 server systemd[1]: Finished Load Kernel Module efi_pstore.
Sep 30 09:26:08 server systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
Sep 30 09:26:08 server systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
Sep 30 09:26:08 server systemd[1]: Finished Create SUID/SGID Wrappers.
Sep 30 09:26:08 server systemd[1]: suid-sgid-wrappers.service: Consumed 165ms CPU time, 3.7M memory peak, 1.3M read from disk.
Sep 30 09:26:08 server systemd[1]: Started activate-virtual-mail-users.service.
Sep 30 09:26:08 server systemd[1]: Import lastlog data into lastlog2 database was skipped because of an unmet condition check (ConditionPathExists=!/var/lib/lastlog/lastlog2.db).
Sep 30 09:26:08 server systemd[1]: Starting nginx-config-reload.service...
Sep 30 09:26:08 server systemd[1]: activate-virtual-mail-users.service: Deactivated successfully.
Sep 30 09:26:08 server systemd[1]: Reloading Nginx Web Server...
Sep 30 09:26:08 server systemd-timesyncd[3820704]: Contacted time server 45.140.164.53:123 (0.nixos.pool.ntp.org).
Sep 30 09:26:08 server nginx[4159131]: nginx: the configuration file /nix/store/4ng7whzy1vrbmxjaqll3rpwcph234lj9-nginx.conf syntax is ok
Sep 30 09:26:08 server nginx[4159131]: nginx: configuration file /nix/store/4ng7whzy1vrbmxjaqll3rpwcph234lj9-nginx.conf test is successful
Sep 30 09:26:08 server systemd-timesyncd[3820704]: Contacted time server 45.140.164.53:123 (0.nixos.pool.ntp.org).
Sep 30 09:26:08 server systemd[1]: Reloaded Nginx Web Server.
Sep 30 09:26:08 server systemd[1]: nginx-config-reload.service: Deactivated successfully.
Sep 30 09:26:08 server systemd[1]: Finished nginx-config-reload.service.
Sep 30 09:26:08 server nixos[4158950]: finished switching to system configuration /nix/store/0xhvyilrd0r96gjl7l0zal8m7d9h4ldi-nixos-system-server-25.11.20250928.e9f00bd
Sep 30 09:26:08 server systemd[1]: nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Sep 30 09:26:09 server sshd-session[4158945]: Received disconnect from 140.77.181.210 port 35828:11: disconnected by user
Sep 30 09:26:09 server sshd-session[4158945]: Disconnected from user root 140.77.181.210 port 35828
Sep 30 09:26:09 server sshd-session[4158942]: pam_unix(sshd:session): session closed for user root
Sep 30 09:26:09 server systemd-logind[526]: Session 1640 logged out. Waiting for processes to exit.
Sep 30 09:26:09 server systemd[1]: session-1640.scope: Deactivated successfully.
Sep 30 09:26:09 server systemd-logind[526]: Removed session 1640.

```
