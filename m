From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Tue, 27 Oct 2026 21:55:18 +0000
Message-ID: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Launching any JACK clients (tested using Reaper and Pianoteq 9) causes a segmentation fault on launch.
On any clients where JACK support is optional (tested using Audacity), only ALSA support is listed.

Last known working unstable hash: 55bfb4d7437bd4e09ab7cba58a43bd68eb310044 lastModified 1791956154
Earliest known broken unstable hash: 02c087f3fe673c9e317f206a627cb6b910336dbe lastModified 1792502884

### Steps to reproduce

Install the current NixOS unstable version with Pipewire and JACK enabled, then launch either Reaper or Pianoteq.

Example: https://wiki.nixos.org/wiki/Electric_guitar_interface_setup

### Minimal reproducer
```nix

```
### Expected behaviour

JACK clients launch normally without issues.

### Screenshots

_No response_

### Relevant log output
```console
[  138.056973] process 'jiixgxa52wb1qpqmsbx4ya6lp1mk5flq-reaper-7.82/opt/REAPER/.reaper-wrapped' started with executable stack
[  138.058773] .reaper-wrapped[6290]: segfault at 402d50 ip 00007d44e9cbda74 sp 00007ffc59ea9560 error 7 in ld-linux-x86-64.so.2[25a74,7d44e9c99000+2e000] likely on CPU 0 (core 0, socket 0)
[  138.058779] Code: 01 00 00 00 48 83 bd 80 fe ff ff 00 0f 85 a4 07 00 00 e8 4f f9 fe ff 48 89 85 80 fd ff ff 49 8b 87 e8 00 00 00 48 85 c0 74 04 <4c> 89 68 08 be 01 00 00 00 4c 89 ef e8 1b dd fd ff be 01 00 00 00
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.58, NixOS, 26.11 (Zokor), 26.11.20261023.3ec6363`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/6nwzgfvznah5rg192x0hnl5ykchdgi59-source`

### Notify maintainers

@K900 @qweered

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579810
