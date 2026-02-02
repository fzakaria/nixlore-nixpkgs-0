From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nautilus: Thumbnails for F3D OBJ files segfault
Date: Mon, 02 Feb 2026 17:33:20 +0000
Message-ID: <486336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486336
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Installing the package `f3d` and then opening a folder with an .obj fails to generate thumbnail. Likely due to nautilus bubble-wrap sandboxing (I have confirmed this doesn't happen in dolphin file manager for example)
Using `f3d` directly works, so this must be related to nautilus.

I was following this wiki page when I found this bug: https://wiki.nixos.org/wiki/Thumbnails

### Steps to reproduce


1. Enable gnome and install f3d for thumbnails:
```
environment.systemPackages = with pkgs; [ f3d ];
    services = {
      displayManager.gdm = {
        enable = true;
      };
      desktopManager = {
        gnome.enable = true;
      };
    };
```
2. Clear thumbnails: `rm -rf ~/.cache/thumbnails`
3. Open a folder with an .obj file for nautilus to try to generate the thumbnail
4. check the segfault with `journalctl -f | grep -i "f3d\|thumbnail"`:
```
[yeshey@hyrulecastle:~]$ journalctl -f | grep -i "f3d\|thumbnail"
fev 02 17:13:42 hyrulecastle kernel: f3d[48042]: segfault at 0 ip 0000000000000000 sp 00007ffde2436f78 error 14 likely on CPU 2 (core 2, socket 0)
fev 02 17:13:42 hyrulecastle systemd-coredump[48046]: Process 48042 (f3d) of user 1000 terminated abnormally with signal 11/SEGV, processing...
fev 02 17:13:43 hyrulecastle systemd-coredump[48047]: Process 48042 (f3d) of user 1000 dumped core.
                                                      Module /nix/store/7ds042zxcxlq1j65wzaxqsbxk9vsvd8f-f3d-3.3.0/bin/f3d without build-id.
                                                      Module libf3d.so.3 without build-id.
                                                      #8  0x00007f6337b37040 _ZN3f3d6detail15interactor_impl9internalsC1ERNS_7optionsERNS0_11window_implERNS0_10scene_implERS1_ (libf3d.so.3 + 0x137040)
                                                      #9  0x00007f6337b32485 _ZN3f3d6detail15interactor_implC1ERNS_7optionsERNS0_11window_implERNS0_10scene_implE (libf3d.so.3 + 0x132485)
                                                      #10 0x00007f6337aeb341 _ZN3f3d6engineC2ERKSt8optionalINS_6window4TypeEEbRKSt8functionIFPFvvEPKcEE (libf3d.so.3 + 0xeb341)
                                                      #11 0x00007f6337aebd24 _ZN3f3d6engine9createEGLEv (libf3d.so.3 + 0xebd24)
                                                      #12 0x000055817f54d45d _ZN10F3DStarter5StartEiPPc (/nix/store/7ds042zxcxlq1j65wzaxqsbxk9vsvd8f-f3d-3.3.0/bin/f3d + 0x8b45d)
                                                      #13 0x000055817f4ea09a main (/nix/store/7ds042zxcxlq1j65wzaxqsbxk9vsvd8f-f3d-3.3.0/bin/f3d + 0x2809a)
                                                      #16 0x000055817f4ea105 _start (/nix/store/7ds042zxcxlq1j65wzaxqsbxk9vsvd8f-f3d-3.3.0/bin/f3d + 0x28105)
                                                      #2  0x000055817f53fcf3 _ZL12_dmon_threadPv (/nix/store/7ds042zxcxlq1j65wzaxqsbxk9vsvd8f-f3d-3.3.0/bin/f3d + 0x7dcf3)
```

I've tried switching to rendering with software but in my limited attempts I couldn't make it work, it might have to do with not having access to GPU devices in the sandbox or not having some required libraries in the sandboxed environment that `f3d` needs

### Expected behaviour

Nautilus should use f3D to generate thumbnails

### Screenshots

_No response_

### Relevant log output

```console
journalctl -f | grep -i "f3d\|thumbnail"
fev 02 17:13:42 hyrulecastle kernel: f3d[48042]: segfault at 0 ip 0000000000000000 sp 00007ffde2436f78 error 14 likely on CPU 2 (core 2, socket 0)
fev 02 17:13:42 hyrulecastle systemd-coredump[48046]: Process 48042 (f3d) of user 1000 terminated abnormally with signal 11/SEGV, processing...
fev 02 17:13:43 hyrulecastle systemd-coredump[48047]: Process 48042 (f3d) of user 1000 dumped core.
                                                      Module /nix/store/7ds042zxcxlq1j65wzaxqsbxk9vsvd8f-f3d-3.3.0/bin/f3d without build-id.
                                                      Module libf3d.so.3 without build-id.
                                                      #8  0x00007f6337b37040 _ZN3f3d6detail15interactor_impl9internalsC1ERNS_7optionsERNS0_11window_implERNS0_10scene_implERS1_ (libf3d.so.3 + 0x137040)
                                                      #9  0x00007f6337b32485 _ZN3f3d6detail15interactor_implC1ERNS_7optionsERNS0_11window_implERNS0_10scene_implE (libf3d.so.3 + 0x132485)
                                                      #10 0x00007f6337aeb341 _ZN3f3d6engineC2ERKSt8optionalINS_6window4TypeEEbRKSt8functionIFPFvvEPKcEE (libf3d.so.3 + 0xeb341)
                                                      #11 0x00007f6337aebd24 _ZN3f3d6engine9createEGLEv (libf3d.so.3 + 0xebd24)
                                                      #12 0x000055817f54d45d _ZN10F3DStarter5StartEiPPc (/nix/store/7ds042zxcxlq1j65wzaxqsbxk9vsvd8f-f3d-3.3.0/bin/f3d + 0x8b45d)
                                                      #13 0x000055817f4ea09a main (/nix/store/7ds042zxcxlq1j65wzaxqsbxk9vsvd8f-f3d-3.3.0/bin/f3d + 0x2809a)
                                                      #16 0x000055817f4ea105 _start (/nix/store/7ds042zxcxlq1j65wzaxqsbxk9vsvd8f-f3d-3.3.0/bin/f3d + 0x28105)
                                                      #2  0x000055817f53fcf3 _ZL12_dmon_threadPv (/nix/store/7ds042zxcxlq1j65wzaxqsbxk9vsvd8f-f3d-3.3.0/bin/f3d + 0x7dcf3)
```

### Additional context

_No response_

### System metadata

[yeshey@hyrulecastle:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 25.11 (Xantusia), 25.11.20260128.fa83fd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/vl17kg85iryyjyf114vkqzskn7s9d5x5-source`


### Notify maintainers

Maintainer Github handles:
@bobby285271  @dasj19  @hedning  @jtojnar 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/486336
