From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/beesd: service start fails with: `line 18: realpath: command not found`
Date: Wed, 19 Nov 2025 23:04:08 +0000
Message-ID: <463320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463320
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When manually stopping and starting the beesd service fails to start

### Steps to reproduce

Add beesd service, switch to new config, stop service manually, try to restart

### Expected behaviour

The beesd service should start successfully, given a valid btrfs fs uuid

### Screenshots

_No response_

### Relevant log output

```console
sudo systemctl status beesd@c8ceb701-9eb1-434d-beb3-79f8bc2030fd
× beesd@c8ceb701-9eb1-434d-beb3-79f8bc2030fd.service - Bees (c8ceb701-9eb1-434d-beb3-79f8bc2030fd)
     Loaded: loaded (/etc/systemd/system/beesd@.service; disabled; preset: ignored)
     Active: failed (Result: exit-code) since Wed 2025-11-19 23:48:43 CET; 6s ago
   Duration: 198ms
 Invocation: c3e77b7896a64b9aa88caf1b6470f313
       Docs: https://github.com/Zygo/bees
    Process: 132717 ExecStart=/nix/store/fvx9zyh01mndjl5appn0wjkj2zfacd39-bees-0.10/sbin/beesd --no-timestamps c8ceb701-9eb1-434d-beb3-79f8bc2030fd (code=exited, status=1/FAILURE)
   Main PID: 132717 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 1.9M read, 0B written
   Mem peak: 2.1M
        CPU: 127ms

Nov 19 23:48:43 nixos-pc systemd[1]: Started Bees (c8ceb701-9eb1-434d-beb3-79f8bc2030fd).
Nov 19 23:48:43 nixos-pc beesd[132745]: /nix/store/fvx9zyh01mndjl5appn0wjkj2zfacd39-bees-0.10/sbin/beesd: line 18: realpath: command not found
Nov 19 23:48:43 nixos-pc beesd[132717]: ERROR: Missing 'bees' agent
Nov 19 23:48:43 nixos-pc systemd[1]: beesd@c8ceb701-9eb1-434d-beb3-79f8bc2030fd.service: Main process exited, code=exited, status=1/FAILURE
Nov 19 23:48:43 nixos-pc systemd[1]: beesd@c8ceb701-9eb1-434d-beb3-79f8bc2030fd.service: Failed with result 'exit-code'.
Nov 19 23:48:43 nixos-pc systemd[1]: beesd@c8ceb701-9eb1-434d-beb3-79f8bc2030fd.service: Consumed 127ms CPU time, 2.1M memory peak, 1.9M read from disk.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.20251110.c244830`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/y49qqnpqd04nkkanxrq1x637qa61ckpg-source`


### Notify maintainers

(I couldn't find any module maintainers, so I used the package maintainer)
@charles-dyfis-net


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
GitHub: https://github.com/NixOS/nixpkgs/issues/463320
