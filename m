From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: activation script does not properly handle socket-activated Accept=yes services
Date: Fri, 19 Jun 2026 07:21:02 +0000
Message-ID: <533205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533205
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use a socket-activated service that gets spawned once per connection:

https://git.snix.dev/snix/snix/src/commit/1f86b75dfa1cdd7ddcd19a893a6dc480c9b230e3/ops/machines/build03/watch-store.nix#L38

Per connection, a service like `watch-store@27-102401-610590_470035167-62227.service` is spawned.

The socket is in state 'listening', and the `watch-store@27-102401-610590_470035167-62227.service` running.

Whenever I rebuild-switch that machine, and deploy a new version of the client, I still see two connections running, not sure if that's intentional:

```
build03 | restarting sysinit-reactivation.target
build03 | starting the following units: snix-copy.service
build03 | the following new units were started: watch-store@28-65538-223455_478038602-62227.service
build03 | Activation successful
build03 | No post-activation keys to upload
        | All done!
```

```
[root@build03:~]# systemctl | grep watch-store
  watch-store@27-102401-610590_470035167-62227.service                                 loaded active     running   watch-store@27-102401-610590_470035167-62227.service
  watch-store@28-65538-223455_478038602-62227.service                                  loaded active     running   PID 223455/UID 62227
  system-watch\x2dstore.slice                                                          loaded active     active    Slice /system/watch-store
  watch-store.socket                                                                   loaded active     listening watch-store.socket
```

However, what's really buggy is re-activation when a new version of the `Accept=yes` type service happens:

```
build03 | reloading user units for root...
build03 | restarting sysinit-reactivation.target
build03 | starting the following units: watch-store@28-65538-223455_478038602-62227.service
build03 | Failed to start watch-store@28-65538-223455_478038602-62227.service
build03 | the following new units were started: watch-store@29-106497-224611_478005112-62227.service
build03 | Activation failed: Child process exited with error code: 4
        | Failed: Child process exited with error code: 4
```

systemd journal:
```
Jun 19 07:05:11 build03 nixos[224253]: switching to system configuration /nix/store/ksnwnjvpj6apsp0rva5zkxlmsy3w0pvj-nixos-system-build03-26.05pre-git
Jun 19 07:05:11 build03 systemd[1]: Stopped target Remote File Systems.
Jun 19 07:05:11 build03 systemd[1]: Stopping PID 223455/UID 62227...
Jun 19 07:05:11 build03 systemd[1]: Stopped target Local File Systems.
Jun 19 07:05:11 build03 systemd[1]: watch-store@28-65538-223455_478038602-62227.service: Deactivated successfully.
Jun 19 07:05:11 build03 systemd[1]: Stopped PID 223455/UID 62227.
Jun 19 07:05:11 build03 systemd[1]: snix-copy.service: Deactivated successfully.
Jun 19 07:05:11 build03 systemd[1]: snix-copy.service: Consumed 267ms CPU time over 6min 18.654s wall clock time, 120.5M memory peak, 25.7M read from disk, 72.7K incoming IP traffic, 3.2M outgoing IP traffic.
Jun 19 07:05:11 build03 sshd-session[224302]: Invalid user sol from 2.57.122.177 port 36886
Jun 19 07:05:11 build03 sshd-session[223802]: Failed password for invalid user manoj from 50.84.211.204 port 38100 ssh2
Jun 19 07:05:11 build03 sshd-session[224302]: pam_unix(sshd:auth): check pass; user unknown
Jun 19 07:05:11 build03 sshd-session[224302]: pam_unix(sshd:auth): authentication failure; logname= uid=0 euid=0 tty=ssh ruser= rhost=2.57.122.177
Jun 19 07:05:12 build03 sshd-session[223802]: Received disconnect from 50.84.211.204 port 38100:11: Bye Bye [preauth]
Jun 19 07:05:12 build03 sshd-session[223802]: Disconnected from invalid user manoj 50.84.211.204 port 38100 [preauth]
Jun 19 07:05:12 build03 systemd[1]: Reload requested from client PID 224253 ('.switch-to-conf') (unit session-862.scope)...
Jun 19 07:05:12 build03 systemd[1]: Reloading...
Jun 19 07:05:12 build03 systemd[1]: Reloading finished in 332 ms.
Jun 19 07:05:12 build03 systemd[222456]: Reexecution requested from client PID 224529 ('switch-to-confi')...
Jun 19 07:05:12 build03 systemd[222456]: Reexecuting.
Jun 19 07:05:12 build03 systemd[222456]: Reload requested from client PID 224529 ('switch-to-confi')...
Jun 19 07:05:12 build03 systemd[222456]: Reloading...
Jun 19 07:05:13 build03 systemd[222456]: Reloading finished in 178 ms.
Jun 19 07:05:13 build03 systemd[222456]: Run user-specific NixOS activation skipped, unmet condition check ConditionUser=!@system
Jun 19 07:05:13 build03 systemd[222456]: Run user-specific NixOS activation skipped, unmet condition check ConditionUser=!@system
Jun 19 07:05:13 build03 systemd[222456]: Reload requested from client PID 224529 ('switch-to-confi')...
Jun 19 07:05:13 build03 systemd[222456]: Reloading...
Jun 19 07:05:13 build03 systemd[222456]: Reloading finished in 182 ms.
Jun 19 07:05:13 build03 systemd[222456]: Run user-specific NixOS activation skipped, unmet condition check ConditionUser=!@system
Jun 19 07:05:13 build03 systemd[1]: Stopped target Reactivate sysinit units.
Jun 19 07:05:13 build03 systemd[1]: Stopping Reactivate sysinit units...
Jun 19 07:05:13 build03 systemd[1]: Reached target Reactivate sysinit units.
Jun 19 07:05:13 build03 systemd[1]: Reached target Local File Systems.
Jun 19 07:05:13 build03 systemd[1]: Load Kernel Module efi_pstore skipped, unmet condition check ConditionKernelModuleLoaded=!efi_pstore
Jun 19 07:05:13 build03 systemd[1]: Starting Create SUID/SGID Wrappers...
Jun 19 07:05:13 build03 systemd[1]: Clear Stale Hibernate Storage Info skipped, unmet condition check ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67
Jun 19 07:05:13 build03 systemd[1]: Rebuild Journal Catalog skipped, unmet condition check ConditionNeedsUpdate=/var
Jun 19 07:05:13 build03 systemd[1]: Save Transient machine-id to Disk skipped, unmet condition check ConditionPathIsMountPoint=/etc/machine-id
Jun 19 07:05:13 build03 systemd[1]: Platform Persistent Storage Archival skipped, unmet condition check ConditionDirectoryNotEmpty=/sys/fs/pstore
Jun 19 07:05:13 build03 systemd[1]: Early TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-uki
Jun 19 07:05:13 build03 systemd[1]: TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-uki
Jun 19 07:05:13 build03 systemd[1]: Update is Completed skipped, no trigger condition checks were met.
Jun 19 07:05:13 build03 systemd[1]: Reached target Remote File Systems.
Jun 19 07:05:13 build03 systemd[1]: Make TPM PCR Policy skipped, unmet condition check ConditionSecurity=measured-uki
Jun 19 07:05:13 build03 sshd-session[224302]: Failed password for invalid user sol from 2.57.122.177 port 36886 ssh2
Jun 19 07:05:13 build03 systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
Jun 19 07:05:13 build03 systemd[1]: Finished Create SUID/SGID Wrappers.
Jun 19 07:05:13 build03 systemd[1]: Import lastlog data into lastlog2 database skipped, unmet condition check ConditionPathExists=!/var/lib/lastlog/lastlog2.db
Jun 19 07:05:13 build03 systemd[1]: Starting linger-users.service...
Jun 19 07:05:13 build03 systemd[1]: Started snix-copy.service.
Jun 19 07:05:13 build03 systemd[1]: SSH Host Keys Generation skipped, no trigger condition checks were met.
Jun 19 07:05:13 build03 systemd[1]: Starting watch-store@28-65538-223455_478038602-62227.service...
Jun 19 07:05:13 build03 (watch-store-go)[224614]: watch-store@28-65538-223455_478038602-62227.service: Expected exactly one socket, got 0.
Jun 19 07:05:13 build03 (watch-store-go)[224614]: watch-store@28-65538-223455_478038602-62227.service: Failed at step SUCCESS spawning /nix/store/79qkivp67yppdpwx1hflghylzs230cqi-watch-store-0.0.1/bin/watch-store-go: Invalid argument
Jun 19 07:05:13 build03 systemd[1]: linger-users.service: Deactivated successfully.
Jun 19 07:05:13 build03 systemd[1]: Finished linger-users.service.
Jun 19 07:05:13 build03 systemd[1]: watch-store@28-65538-223455_478038602-62227.service: Failed with result 'protocol'.
Jun 19 07:05:13 build03 systemd[1]: Failed to start watch-store@28-65538-223455_478038602-62227.service.
Jun 19 07:05:13 build03 systemd[1]: Starting PID 224611/UID 62227...
Jun 19 07:05:13 build03 systemd[1]: Started PID 224611/UID 62227.
Jun 19 07:05:13 build03 nixos[224253]: switching to system configuration /nix/store/ksnwnjvpj6apsp0rva5zkxlmsy3w0pvj-nixos-system-build03-26.05pre-git failed (status 4)
```

It then just crashloops trying to restart things:
```
Jun 19 07:07:35 build03 systemd[1]: Starting watch-store@28-65538-223455_478038602-62227.service...
Jun 19 07:07:35 build03 (watch-store-go)[224755]: watch-store@28-65538-223455_478038602-62227.service: Expected exactly one socket, got 0.
Jun 19 07:07:35 build03 (watch-store-go)[224755]: watch-store@28-65538-223455_478038602-62227.service: Failed at step SUCCESS spawning /nix/store/79qkivp67yppdpwx1hflghylzs230cqi-watch-store-0.0.1/bin/watch-store-go: Invalid argument
Jun 19 07:07:35 build03 systemd[1]: watch-store@28-65538-223455_478038602-62227.service: Failed with result 'protocol'.
Jun 19 07:07:35 build03 systemd[1]: Failed to start watch-store@28-65538-223455_478038602-62227.service.
Jun 19 07:07:40 build03 systemd[1]: watch-store@28-65538-223455_478038602-62227.service: Scheduled restart job, restart counter is at 28.
Jun 19 07:07:40 build03 systemd[1]: Starting watch-store@28-65538-223455_478038602-62227.service...
Jun 19 07:07:40 build03 (watch-store-go)[224756]: watch-store@28-65538-223455_478038602-62227.service: Expected exactly one socket, got 0.
Jun 19 07:07:40 build03 (watch-store-go)[224756]: watch-store@28-65538-223455_478038602-62227.service: Failed at step SUCCESS spawning /nix/store/79qkivp67yppdpwx1hflghylzs230cqi-watch-store-0.0.1/bin/watch-store-go: Invalid argument
Jun 19 07:07:40 build03 systemd[1]: watch-store@28-65538-223455_478038602-62227.service: Failed with result 'protocol'.
Jun 19 07:07:40 build03 systemd[1]: Failed to start watch-store@28-65538-223455_478038602-62227.service.
Jun 19 07:07:45 build03 systemd[1]: watch-store@28-65538-223455_478038602-62227.service: Scheduled restart job, restart counter is at 29.
Jun 19 07:07:45 build03 systemd[1]: Starting watch-store@28-65538-223455_478038602-62227.service...
Jun 19 07:07:45 build03 (watch-store-go)[224759]: watch-store@28-65538-223455_478038602-62227.service: Expected exactly one socket, got 0.
Jun 19 07:07:45 build03 (watch-store-go)[224759]: watch-store@28-65538-223455_478038602-62227.service: Failed at step SUCCESS spawning /nix/store/79qkivp67yppdpwx1hflghylzs230cqi-watch-store-0.0.1/bin/watch-store-go: Invalid argument
Jun 19 07:07:45 build03 systemd[1]: watch-store@28-65538-223455_478038602-62227.service: Failed with result 'protocol'.
Jun 19 07:07:45 build03 systemd[1]: Failed to start watch-store@28-65538-223455_478038602-62227.service.
Jun 19 07:07:50 build03 systemd[1]: watch-store@28-65538-223455_478038602-62227.service: Scheduled restart job, restart counter is at 30.
Jun 19 07:07:50 build03 systemd[1]: Starting watch-store@28-65538-223455_478038602-62227.service...
Jun 19 07:07:50 build03 (watch-store-go)[224763]: watch-store@28-65538-223455_478038602-62227.service: Expected exactly one socket, got 0.
Jun 19 07:07:50 build03 (watch-store-go)[224763]: watch-store@28-65538-223455_478038602-62227.service: Failed at step SUCCESS spawning /nix/store/79qkivp67yppdpwx1hflghylzs230cqi-watch-store-0.0.1/bin/watch-store-go: Invalid argument
Jun 19 07:07:50 build03 systemd[1]: watch-store@28-65538-223455_478038602-62227.service: Failed with result 'protocol'.
Jun 19 07:07:50 build03 systemd[1]: Failed to start watch-store@28-65538-223455_478038602-62227.service.
```

```
[root@build03:~]# systemctl | grep watch-store
● watch-store@28-65538-223455_478038602-62227.service                                  loaded activating auto-restart watch-store@28-65538-223455_478038602-62227.service
  watch-store@29-106497-224611_478005112-62227.service                                 loaded active     running      PID 224611/UID 62227
  system-watch\x2dstore.slice                                                          loaded active     active       Slice /system/watch-store
  watch-store.socket                                                                   loaded active     listening    watch-store.socket
```

I guess the right behaviour would be that old watch-store@ instances, should NOT be restarted by the activation script, as they refer to existing connections.

The activation script cannot reason about what activated them, it's not necessarily a local connection. 

These service instances should probably be stopped (sending a SIGTERM, hopefully causing the signal handler of the process to gracefully drop clients), the .socket to be restarted (which refers to the new service), and then it's up to systemd to spin a new watch-store@ instance, using the new service.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533205
