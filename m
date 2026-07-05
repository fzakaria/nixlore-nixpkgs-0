From: "kekneus373" <kekneus373@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?xf86-video-ati:_"undefined_symbol:_exaWaitSync"_after_25.11_?= =?utf-8?q?=E2=86=92_26.05_upgrade_on_ATI_Radeon_hardware?=
Date: Sun, 05 Jul 2026 19:56:40 +0000
Message-ID: <538767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538767
X-GitHub-Login: kekneus373
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

After upgrading from NixOS 25.11 to 26.05, X11 fails to start on systems with legacy AMD Radeon GPUs (specifically the [Radeon X1300/R500 family](https://wiki.gentoo.org/wiki/Radeon#:~:text=RV560%2C%20RV570%2C%20R580-,X1300%2DX2300%2C%20HD2300,-2.1)). The radeon_drv.so driver module cannot load due to a missing exaWaitSync symbol, leaving the system stuck at the console with no graphical session.

### Steps to reproduce

1. Start with a NixOS 25.11 system using ATI Radeon X1300 (or any R500-family GPU: RV560, RV570, R580, X1300, X2300, HD2000 series)
2. Upgrade to NixOS 26.05 using standard update procedure
3. Reboot system
4. Observe `[FAILED] display-manager.service: Failed with result 'exit-code'`
5. Attempt to start X11 manually → fails with undefined symbol: exaWaitSync

### Expected behaviour

X11 session (lightdm + XFCE) should start normally as it did under 25.11.

### Screenshots

https://github.com/user-attachments/assets/467239e8-f65f-4261-b3cc-a640c1c1ed90

https://github.com/user-attachments/assets/ffc33b81-fae6-4fc6-948d-67eeb230721a

https://github.com/user-attachments/assets/a9d88b25-51c7-4f46-9549-e1ff694af953

### Relevant log output
```console
# /var/log/X.0.log (may contain spelling errors - had to use OCR)

[342.884] (II) Module ati: vendor="X.Org Foundation"
[342.884]    compiled for 1.21.1.23, module version = 22.0.0 
[342.884]    Module class: X.Org Video Driver 
[342.884]    ABI class: X.Org Video Driver, version 25.2 
[342.885] (II) LoadModule: "radeon"
[342.886] (II) Loading /nixistore/0946zw5906plambmdftzkfOlx17Www-xf86-video-ati-22.0.0/lib/xorgtmodules/driverstradeon_drv.SO
[342.886] (EE) Failed to load inixistore/03w5zw5906plambmd3bzkfpOlx17bwww-xf86-video-ati-22.0.0/11b/xorg/modules/drivers/radeon_drv.so: /nix/store/03w5zw5906pleatmd3bzkfpOlx17bwww-xf86-video-ati-22.0.0/lib/xorg/modules/drivers/radeon_drv.so: undefined symbol: exaWaitSync
[342.886] (EE) Failed to load module "radeon" (loader failed, 0)
[342.886] (EE) No drivers available
[342.886] (EE) Fatal server error
[342.886] (EE) no screens found
[342.886] (EE) please consult the The X.Org Foundation support at http://wiki.x.org for help.
[342.886] (EE) Please also check the log file et "/var/log/X.0.log" for additional information.
[342.886] (EE) Server terminated with error (1). Closing log file.
```
### Additional context

This issue appears related to a known upstream problem with EXA symbol exports in X.Org Server 1.21.1.23:
- [X.Org mailing list discussion](https://www.mail-archive.com/xorg@lists.x.org/msg07056.html)

The `exaWaitSync` symbol was likely removed or renamed in a recent X.Org Server update, but `xf86-video-ati` was not properly updated to reflect this change. Given that:
- The hardware is legacy (2006-era GPU)
- The driver is no longer actively maintained upstream
- The symbol issue exists in the X.Org Server itself

This may require either:
1. A patch to `xf86-video-ati` in nixpkgs to handle the missing symbol
2. A dependency fix ensuring proper linking with the EXA library
3. A fallback to use modesetting driver instead of the legacy radeon driver

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.91, NixOS, 25.11 (Xantusia), 25.11.11422.25f538306313`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/snl5y2ljnxfaz7a7hih2f67n1wvj69jk-nixos-26.05/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/538767
