From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncoid: `pv 1.11.0` causes coredump due to new use of `setitimer` syscall
Date: Sun, 28 Jun 2026 07:41:21 +0000
Message-ID: <536222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536222
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`pv 1.11.0` added a timer interrupt for spliced transfers to prevent progress display lockup when the receiver stalls. This feature introduces calls to the `setitimer` system call.

Upstream `pv` commit https://codeberg.org/ivarch/pv/commit/d075ddf1ed0dbe10edcb9725433f3242d15c0cc1 adds the use of a timer interrupt with `setitimer`.

syncoid uses `pv` in the command pushes, and by default the services.syncoid module uses a restrictive `systemd.services.syncoid-COMMAND-NAME.serviceConfig.SystemCallFilter` setting with `"~@timer"` which prevents this, causing a coredump in pv and a failure of the syncoid push.

https://github.com/NixOS/nixpkgs/blob/1ad90b38936b5c25766bfb766fe1ba715c5fdb90/nixos/modules/services/backup/syncoid.nix#L462

This is an issue that will affect any NixOS installation using the services.syncoid module with `pv >= 1.11.0`.

```
Jun 27 16:00:01 xnix syncoid[221701]: INFO: Sending incremental tank/state@syncoid_system_2026-06-27:15:45:14-GMT02:00 ... syncoid_system_2026-06-27:16:00:01-GMT02:00 to root@REDACTED>
Jun 27 16:00:01 xnix systemd-coredump[221972]: [🡕] Process 221964 (pv) of user 989 dumped core.

                                               Module pv without build-id.
                                               Stack trace of thread 221964:
                                               #0  0x0000720bdcf4caeb setitimer (libc.so.6 + 0xe2aeb)
                                               #1  0x0000559346f8b4a8 pv_transfer (pv + 0x174a8)
                                               #2  0x0000559346f855af pv_main_loop (pv + 0x115af)
                                               #3  0x0000559346f79236 main (pv + 0x5236)
                                               #4  0x0000720bdce95285 __libc_start_call_main (libc.so.6 + 0x2b285)
                                               #5  0x0000720bdce95338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                                               #6  0x0000559346f79b85 _start (pv + 0x5b85)
                                               ELF object binary architecture: AMD x86-64
```

### Steps to reproduce

Use zfs and update to a commit where `pv >= 1.11.0`, enable a syncoid push command like so:

```
  services.syncoid = {
    enable = true;
    interval = "*:00/15";

    commands = {
      "push-state" = {
        source = "tank/somedata";
        target = "root@SOMEWHERE:desttank/backup-target/system/somedata";
        extraArgs = [
          "--recursive"
          "--create-bookmark"
          "--delete-target-snapshots"
          "--sshkey=${config.sops.secrets."SOMEPATH/SOMEKEY".path}"
          "--sshoption=StrictHostKeyChecking=no"
          "--sshoption=UserKnownHostsFile=/dev/null"
        ];
      };
    };
  };
```

### Expected behaviour

`pv` doesn't coredump due to a lack of timer capabilities from the generated `systemd.serviceConfig.SystemCallFilter`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I've submitted PR #536223 which resolves the issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.13, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(x): `""`
 - nixpkgs: `/nix/store/wgvvbx14rkkisi3r2zbgfh50c263wii4-source`

### Notify maintainers

@ju1m @lopsided98 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536222
