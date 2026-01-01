From: "lorinder" <lorinder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rawtherapee: Crash on startup
Date: Thu, 01 Jan 2026 09:26:51 +0000
Message-ID: <475835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475835
X-GitHub-Login: lorinder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When running `rawtherapee` (from the terminal CLI), I immediately get a segfault.  I have no cache files or config files installed for rawtherapee.

A `gdb` backtrace of the crash is as follows:
```
0x00007ffff69d9a20 in Glib::ustring::ustring(Glib::ustring const&) ()
   from /nix/store/xcxvyn54vzdzlss1yb4ma7vx12d2bdqr-glibmm-2.66.8/lib/libglibmm-2.4.so.1
(gdb) where
#0  0x00007ffff69d9a20 in Glib::ustring::ustring(Glib::ustring const&) ()
   from /nix/store/xcxvyn54vzdzlss1yb4ma7vx12d2bdqr-glibmm-2.66.8/lib/libglibmm-2.4.so.1
#1  0x00005555562c6327 in rtengine::procparams::ColorManagementParams::ColorManagementParams() ()
#2  0x00005555559034c0 in _GLOBAL__sub_I_histogrampanel.cc ()
#3  0x00007ffff442a5f4 in __libc_start_main_impl ()
   from /nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6
#4  0x000055555590f685 in _start ()
```
This suggests that the following bug is presumably causing the problem: <https://github.com/RawTherapee/RawTherapee/issues/7443>.  I have not yet tried to apply the patch to fix this mentioned in that report.

### Steps to reproduce

Type `rawtherapee` from a terminal.

### Expected behaviour

I would expect the GUI to come up.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

  - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

### Notify maintainers

@jcumming @2chilled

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475835
