From: "codethief" <codethief@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmware-workstation: vmware-mount segfaults right away
Date: Tue, 12 Aug 2025 18:23:10 +0000
Message-ID: <433159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433159
X-GitHub-Login: codethief
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug
```
$ export NIXPKGS_ALLOW_UNFREE=1
$ nix-shell -p vmware-workstation  # This downloads VMware-Workstation-Full-17.6.4-24832109.x86_64.bundle
$ vmware-mount --help  # parameters don't seem to matter
Segmentation fault         (core dumped) vmware-mount
```
### Steps to reproduce

See above

### Expected behaviour

`vmware-mount` should not crash

### Screenshots

_No response_

### Relevant log output
```console
$ sudo dmesg
[…]
[246179.115604] vmware-mount[1103203]: segfault at 0 ip 00007fc0aef81e9d sp 00007ffcd1ac0638 error 4 in libc.so.6[181e9d,7fc0aee28000+17f000] likely on CPU 1 (core 1, socket 0)
[246179.115640] Code: 00 00 66 2e 0f 1f 84 00 00 00 00 00 90 f3 0f 1e fa 89 f8 48 89 fa c5 f9 ef c0 25 ff 0f 00 00 3d e0 0f 00 00 0f 87 33 01 00 00 <c5> fd 74 0f c5 fd d7 c1 85 c0 74 57 f3 0f bc c0 c5 f8 77 c3 66 66


(I can provide a core dump if needed.)
```
### Additional context

_No response_

### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.11 (Xantusia), 25.11.20250812.695d5db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/77lvwkfifaxaxjncjvr0fc7mwjnrdhfl-source`
```
### Notify maintainers

@cawilliamson @deinferno @vifino

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433159
