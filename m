From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardinfo2: wrong path to hwinfo2_fetch_sysdata in service
Date: Wed, 25 Feb 2026 22:35:22 +0000
Message-ID: <494172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494172
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The rewrite for the .service file gives the wrong path to hwinfo2_fetch_sysdata. It is currently set to $out/hwinfo2_fetch_sysdata but should be $out/bin/hwinfo2_fetch_sysdata.

### Steps to reproduce

add this to your config
```
system.packages = [ pkgs.hwinfo2 ];
systemd.packages = [ pkgs.hwinfo2 ];
```
then as root
```
systemctl start hwinfo2.service
journalctl -u hardinfo2.service
```

### Expected behaviour

it works

### Screenshots

_No response_

### Relevant log output

```console
× hardinfo2.service - Hardinfo2 support for root access
     Loaded: loaded (/etc/systemd/system/hardinfo2.service; linked; preset: ignored)
     Active: failed (Result: exit-code) since Wed 2026-02-25 17:27:41 EST; 9s ago
 Invocation: 41b62b2350764569b4e3502044355546
    Process: 227832 ExecStart=/nix/store/cz1nbg6g87hza11sjcaimw5igzhzyx86-hardinfo2-2.2.13/hwinfo2_fetch_sysdata (code=exited, status=203/EXEC)
   Main PID: 227832 (code=exited, status=203/EXEC)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 1.7M
        CPU: 2ms

Feb 25 17:27:41 snail systemd[1]: Starting Hardinfo2 support for root access...
Feb 25 17:27:41 snail (_sysdata)[227832]: hardinfo2.service: Unable to locate executable '/nix/store/cz1nbg6g87hza11sjcaimw5igzhzyx86-hardinfo2-2.2.13/hwinfo2_fetch_sysdata': No such file or directory
Feb 25 17:27:41 snail (_sysdata)[227832]: hardinfo2.service: Failed at step EXEC spawning /nix/store/cz1nbg6g87hza11sjcaimw5igzhzyx86-hardinfo2-2.2.13/hwinfo2_fetch_sysdata: No such file or directory
Feb 25 17:27:41 snail systemd[1]: hardinfo2.service: Main process exited, code=exited, status=203/EXEC
Feb 25 17:27:41 snail systemd[1]: hardinfo2.service: Failed with result 'exit-code'.
Feb 25 17:27:41 snail systemd[1]: Failed to start Hardinfo2 support for root access.
```

### Additional context

No changes to this package on master so I assume it's present there, too.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 25.11 (Xantusia), 25.11.20260120.3ceaaa8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/x2r24fmnvsmcb8sz2fqszbnp72v14hs2-source`

### Notify maintainers

@Sigmanificient @06kellyjac 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494172
