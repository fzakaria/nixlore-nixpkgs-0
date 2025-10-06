From: "I-like-stuff" <I-like-stuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/resolvconf: Start script empty
Date: Mon, 06 Oct 2025 19:37:21 +0000
Message-ID: <449232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449232
X-GitHub-Login: I-like-stuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The systemd start script for resolvconf is empty, resulting in a ``Exec format error`` when the service starts, it's also preventing me from having a successful system rebuild when doing ``nixos-rebuild switch``

### Steps to reproduce

I just updated my nixos install using ``sudo nix flake update`` and then ``sudo nixos-rebuild switch``

### Expected behaviour

after updating flakes, doing ``sudo nixos-rebuild switch`` should let me rebuild my system successfully 

### Screenshots

_No response_

### Relevant log output

```console
when doing ``sudo nixos-rebuild switch``

building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for ash18...
restarting sysinit-reactivation.target
Failed to restart sysinit-reactivation.target: Unit sysinit-reactivation.target is masked.
the following new units were started: NetworkManager-dispatcher.service
warning: the following units failed: resolvconf.service, systemd-timesyncd.service
× resolvconf.service - resolvconf update
     Loaded: loaded (/etc/systemd/system/resolvconf.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Mon 2025-10-06 22:29:03 +03; 650ms ago
 Invocation: d8d28a96aca046f4827b8b8545b9673f
    Process: 9861 ExecStart=/nix/store/ld071g5kj8qj08b81icg1mb27vfkpx77-unit-script-resolvconf-start/bin/resolvconf-start (code=exited, status=203/EXEC)
   Main PID: 9861 (code=exited, status=203/EXEC)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 1.8M
        CPU: 3ms

Oct 06 22:29:03 nixos systemd[1]: Starting resolvconf update...
Oct 06 22:29:03 nixos (nf-start)[9861]: resolvconf.service: Failed to execute /nix/store/ld071g5kj8qj08b81icg1mb27vfkpx77-unit-script-resolvconf-start/bin/resolvconf-start: Exec format error
Oct 06 22:29:03 nixos (nf-start)[9861]: resolvconf.service: Failed at step EXEC spawning /nix/store/ld071g5kj8qj08b81icg1mb27vfkpx77-unit-script-resolvconf-start/bin/resolvconf-start: Exec format error
Oct 06 22:29:03 nixos systemd[1]: resolvconf.service: Main process exited, code=exited, status=203/EXEC
Oct 06 22:29:03 nixos systemd[1]: resolvconf.service: Failed with result 'exit-code'.
Oct 06 22:29:03 nixos systemd[1]: Failed to start resolvconf update.

× systemd-timesyncd.service - Network Time Synchronization
     Loaded: loaded (/etc/systemd/system/systemd-timesyncd.service; enabled; preset: ignored)
    Drop-In: /nix/store/cm8xkvc2b0ilird7icihzki73i12bq2y-system-units/systemd-timesyncd.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Mon 2025-10-06 22:29:03 +03; 759ms ago
 Invocation: 22be2f2726c148bea58c78bb7e259591
       Docs: man:systemd-timesyncd.service(8)
    Process: 9854 ExecStartPre=/nix/store/minfcpc7nrni7vnba2qc0zw9v8iqwhya-unit-script-systemd-timesyncd-pre-start/bin/systemd-timesyncd-pre-start (code=exited, status=203/EXEC)

Oct 06 22:29:03 nixos systemd[1]: systemd-timesyncd.service: Scheduled restart job, restart counter is at 5.
Oct 06 22:29:03 nixos systemd[1]: systemd-timesyncd.service: Start request repeated too quickly.
Oct 06 22:29:03 nixos systemd[1]: systemd-timesyncd.service: Failed with result 'exit-code'.
Oct 06 22:29:03 nixos systemd[1]: Failed to start Network Time Synchronization.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/2pb5bwspscwb3xqx836mbjxwi6k90fbs-nixos-system-nixos-25.11.20251002.7df7ff7/bin/switch-to-configuration switch' returned non-zero exit status 4.

here's journal entry for the systemd-timesyncd service:

░░ The process' exit code is 'exited' and its exit status is 203.
Oct 06 22:29:42 nixos systemd[1]: systemd-timesyncd.service: Failed with result 'exit-code'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ The process' exit code is 'exited' and its exit status is 203.
Oct 06 22:29:42 nixos systemd[1]: systemd-timesyncd.service: Failed with result 'exit-code'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit systemd-timesyncd.service has entered the 'failed' state with result 'exit-code'.
Oct 06 22:29:42 nixos systemd[1]: Failed to start Network Time Synchronization.
░░ Subject: A start job for unit systemd-timesyncd.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-timesyncd.service has finished with a failure.
░░ 
░░ The job identifier is 5435 and the job result is failed.
Oct 06 22:29:42 nixos systemd[1]: systemd-timesyncd.service: Scheduled restart job, restart counter is at 5.
░░ Subject: Automatic restarting of a unit has been scheduled
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ Automatic restarting of the unit systemd-timesyncd.service has been scheduled, as the result for
░░ the configured Restart= setting for the unit.
Oct 06 22:29:42 nixos systemd[1]: systemd-timesyncd.service: Start request repeated too quickly.
Oct 06 22:29:42 nixos systemd[1]: systemd-timesyncd.service: Failed with result 'exit-code'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit systemd-timesyncd.service has entered the 'failed' state with result 'exit-code'.
Oct 06 22:29:42 nixos systemd[1]: Failed to start Network Time Synchronization.
░░ Subject: A start job for unit systemd-timesyncd.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-timesyncd.service has finished with a failure.
░░ 
░░ The job identifier is 5448 and the job result is failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@ncfavier  
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/449232
