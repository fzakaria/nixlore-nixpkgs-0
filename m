From: "Dinth" <Dinth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcamera: libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
Date: Wed, 20 Aug 2025 18:31:25 +0000
Message-ID: <435350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435350
X-GitHub-Login: Dinth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hi. Im trying to set up built in webcam on Surface Go 2, but after adding:
```
  environment.systemPackages = with pkgs; [
    libcamera
  ];
```
Im getting those recurring errors:
```
Aug 20 12:21:51 dinth-nixos-desktop wireplumber[2391]: [0:01:52.781361724] [2391]  INFO IPAManager ipa_manager.cpp:137 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
Aug 20 12:21:51 dinth-nixos-desktop wireplumber[2391]: [0:01:52.784063654] [2391]  INFO Camera camera_manager.cpp:326 libcamera v0.5.1
```
sometimes also:
```
Aug 20 12:21:51 dinth-nixos-desktop wireplumber[2391]: [0:01:52.891518311] [2419] ERROR IPAManager ipa_manager.h:47 Failed to load proxy
Aug 20 12:21:51 dinth-nixos-desktop kernel: wireplumber[2419]: segfault at 0 ip 00007f6370df83ab sp 00007f635effbec0 error 4 in libcamera.so.0.5.1[a93ab,7f6370dc7000+10b000] likely on CPU 3 (core 1, socket 0)
Aug 20 12:21:51 dinth-nixos-desktop kernel: Code: a0 48 8d 75 98 c7 45 98 00 00 00 00 4c 89 e7 8d 50 01 89 45 9c 89 93 f0 01 00 00 e8 7f 02 fd ff 48 8b bb 50 01 00 00 4c 89 e6 <48> 8b 07 ff 50 18 4c 8b 6d c8 4c 8b 65 c0 4d 39 e5 74 17 66 90 4c
Aug 20 12:21:51 dinth-nixos-desktop systemd-coredump[2420]: Process 2391 (wireplumber) of user 175 terminated abnormally with signal 11/SEGV, processing...
```
and then it dumps the core.
I may be looking at a hardware issue with the camera, as its not fully supported, but the line where it looks for something in `/nix/store/src/ipa` suggests that there's also a glitch with the package.

### Steps to reproduce

1. Add
```
  environment.systemPackages = with pkgs; [
    libcamera
  ];
```
to the config.
2. reboot
3. journalctl -b 0 | grep camera

### Expected behaviour

The package should at least not look for modules in the path which doesnt exist

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.19, NixOS, 25.11 (Xantusia), 25.11.20250814.fbcf476`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.4`
- channels(root): `"nixos-25.05"`
- nixpkgs: `/nix/store/75d0qr8zvhv921ili0y2fqxa5drl9xpi-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/435350
