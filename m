From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixops_unstable_minimal: does not work under NixOS 25.11
Date: Thu, 04 Dec 2025 15:00:55 +0000
Message-ID: <467844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467844
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Cannot run `nixops` program under NixOS 25.11:
```shell
[me@mymachine:~]$ hostnamectl
     Static hostname: mymachine
           Icon name: computer-vm
             Chassis: vm 🖴
   Chassis Asset Tag: No Asset Tag
          Machine ID: **REDACTED**
             Boot ID: **REDACTED**
        AF_VSOCK CID: **REDACTED**
      Virtualization: vmware
    Operating System: NixOS 25.11 (Xantusia)           
         CPE OS Name: cpe:/o:nixos:nixos:25.11
      OS Support End: Tue 2026-06-30
OS Support Remaining: 6month 3w 3d
              Kernel: Linux 6.12.59
        Architecture: x86-64
     Hardware Vendor: VMware, Inc.
      Hardware Model: VMware7,1
    Hardware Version: None
    Firmware Version: VMW71.00V.16221537.B64.2005150253
       Firmware Date: Fri 2020-05-15
        Firmware Age: 5y 6month 2w 6d                  

```
### Steps to reproduce
```shell
[me@mymachine:~]$ nix-shell -p nixops_unstable_minimal

[nix-shell:~]$ nixops --version
Traceback (most recent call last):
  File "/nix/store/p7zck3dp4axj18w5p8jd8bj9af986pcg-nixops-1.7-unstable-2024-02-28/bin/.nixops-wrapped", line 6, in <module>
    from nixops.__main__ import main
  File "/nix/store/p7zck3dp4axj18w5p8jd8bj9af986pcg-nixops-1.7-unstable-2024-02-28/lib/python3.13/site-packages/nixops/__main__.py", line 35, in <module>
    from nixops.script_defs import setup_logging
  File "/nix/store/p7zck3dp4axj18w5p8jd8bj9af986pcg-nixops-1.7-unstable-2024-02-28/lib/python3.13/site-packages/nixops/script_defs.py", line 25, in <module>
    import pipes
ModuleNotFoundError: No module named 'pipes'

```
### Expected behaviour

The `nixops --version` command should return the version number.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```shell
[me@mymachine:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.650.8bb5646e0bed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(me): `"home-manager-23.05.tar.gz"`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/z1dcmczhn4abgvm94nqmdm1lc4i2df4f-nixos-25.11/nixos`
```
### Notify maintainers

@AmineChikhaoui
@roberth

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467844
