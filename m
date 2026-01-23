From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/apparmor: causes `audit-rules-nixos.service` to fail
Date: Fri, 23 Jan 2026 14:21:41 +0000
Message-ID: <483085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483085
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`nixos-rebuild` returns the following error: `There was an error in line 2 of /nix/store/wvrq7i4cyqfn54c05h2qra65vmn6jkf6-audit.rules/audit.rules
`. Logging does seem to work as the logfile's timestamp is changing in realtime.

If I disable apparmor and reboot, the problem goes away.

audit.rules contents:
```
-D
-b 1024
-f 1
-r 0
-a exit,always -F arch=b64 -S execve -F key=exec
-a exit,always -F arch=b32 -S execve -F key=exec

-e 1
```

```
restarting sysinit-reactivation.target
reloading the following units: dbus-broker.service
restarting the following units: polkit.service
the following new units were started: cups-browsed.service, NetworkManager-dispatcher.service
warning: the following units failed: audit-rules-nixos.service
× audit-rules-nixos.service - Load Audit Rules
     Loaded: loaded (/etc/systemd/system/audit-rules-nixos.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Fri 2026-01-23 14:58:20 CET; 527ms ago
 Invocation: 7cec3a66c28d4a90a92946cf87512be5
    Process: 391450 ExecStart=/nix/store/ff7hrmdiblm0x6053k0z4famcvhj52i2-audit-4.1.2-unstable-2025-09-06-bin/bin/auditctl -R /nix/store/wvrq7i4cyqfn54c05h2qra65vmn6jkf6-audit.rules/audit.rules (code=exited, status=1/FAILURE)
    Process: 391459 ExecStopPost=/nix/store/ff7hrmdiblm0x6053k0z4famcvhj52i2-audit-4.1.2-unstable-2025-09-06-bin/bin/auditctl -e 0 (code=exited, status=255/EXCEPTION)
   Main PID: 391450 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2.3M
        CPU: 8ms

janv. 23 14:58:20 mjolnir systemd[1]: Starting Load Audit Rules...
janv. 23 14:58:20 mjolnir auditctl[391450]: No rules
janv. 23 14:58:20 mjolnir auditctl[391450]: There was an error in line 2 of /nix/store/wvrq7i4cyqfn54c05h2qra65vmn6jkf6-audit.rules/audit.rules
janv. 23 14:58:20 mjolnir systemd[1]: audit-rules-nixos.service: Main process exited, code=exited, status=1/FAILURE
janv. 23 14:58:20 mjolnir auditctl[391459]: There was an error while processing parameters
janv. 23 14:58:20 mjolnir systemd[1]: audit-rules-nixos.service: Control process exited, code=exited, status=255/EXCEPTION
janv. 23 14:58:20 mjolnir systemd[1]: audit-rules-nixos.service: Failed with result 'exit-code'.
janv. 23 14:58:20 mjolnir systemd[1]: Failed to start Load Audit Rules.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/0yazsbw9b7mwl9nxvx7ic73y7hmmkzcd-nixos-system-mjolnir-26.05.20260122.0f44e26/bin/switch-to-configuration switch' returned non-zero exit status 4.
```

### Steps to reproduce

EDIT: addded apparmor config

```nix
{
  lib,
  enable,
  ...
}:
{
  config = lib.mkIf enable {
    services.dbus.apparmor = "enabled";

    security = {


      apparmor = {
        enable = true;
        enableCache = true;
        killUnconfinedConfinables = false;
        packages = [
          pkgs.apparmor-profiles
          pkgs.roddhjav-apparmor-rules
        ];

        policies = {
        };
      };

      auditd = {
        enable = true;
        settings = {
          num_logs = 10;
          max_log_file = 300; # MiB
          max_log_file_action = "rotate";
          space_left = "10%";
          space_left_action = "rotate";
          disk_full_action = "suspend";
        };
      };

      audit = {
        enable = true;
        rules = [
          "-a exit,always -F arch=b64 -S execve"
          "-a exit,always -F arch=b32 -S execve"
        ];
      };
    };

    systemd.tmpfiles.rules = [
      "d /var/log/audit 0750 root log"
      "f /var/log/audit/audit.log 0640 root log"
    ];
  };
}
```

### Expected behaviour

`audit-rules-nixos.service` should run without error

### Screenshots

_No response_

### Relevant log output

```console
 sudo /nix/store/ff7hrmdiblm0x6053k0z4famcvhj52i2-audit-4.1.2-unstable-2025-09-06-bin/bin/auditctl -R /nix/store/wvrq7i4cyqfn54c05h2qra65vmn6jkf6-audit.rules/audit.rules
No rules

 sudo auditctl -s
enabled 1
failure 1
pid 1925
rate_limit 0
backlog_limit 1024
lost 123
backlog 0
backlog_wait_time 60000
backlog_wait_time_actual 0
loginuid_immutable 0 unlocked

 sudo auditctl -l
No rules

 cat /nix/store/wvrq7i4cyqfn54c05h2qra65vmn6jkf6-audit.rules/audit.rules
-D
-b 1024
-f 1
-r 0
-a exit,always -F arch=b64 -S execve -F key=exec
-a exit,always -F arch=b32 -S execve -F key=exec

-e 1

 sudo lsd -la /var/log/audit
drwxr-x--- root log   40 B  Fri Jan 16 17:30:51 2026  .
drwxr-xr-x root root 190 B  Wed Jan 14 22:52:56 2026  ..
.rw-r----- root log   12 MB Fri Jan 23 15:03:22 2026  audit.log
.r-------- root root 455 MB Fri Jan 16 00:36:09 2026  audit.log.1

 date
ven. 23 janv. 2026 15:03:26 CET

 sudo lsd -la /var/log/audit
drwxr-x--- root log   40 B  Fri Jan 16 17:30:51 2026  .
drwxr-xr-x root root 190 B  Wed Jan 14 22:52:56 2026  ..
.rw-r----- root log   12 MB Fri Jan 23 15:05:02 2026  audit.log
.r-------- root root 455 MB Fri Jan 16 00:36:09 2026  audit.log.1

 date
ven. 23 janv. 2026 15:05:05 CET
```

### Additional context

I also have `apparmor` and `dbus-broker`, in case that's relevant.

I need to enable auditing to provide the logs to crowdsec's `crowdsecurity/auditd` collection.

I'm using my own fork of `nixpkgs` based on `nixos-unstable` and a few additional commits, unrelated to auditing.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260122.0f44e26`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/5mn0d11dar1r9az3fzwwjmdd7rlb0d9c-source`

### Notify maintainers

@nikstur @LordGrimmauld as you were the last to modify / review this module

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483085
