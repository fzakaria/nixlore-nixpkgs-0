From: "TheOneWithTheBraid" <TheOneWithTheBraid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system/boot/systemd: FIDO2 in systemd stage 1 does not include PC/SC
Date: Wed, 30 Sep 2026 19:24:28 +0000
Message-ID: <568766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568766
X-GitHub-Login: TheOneWithTheBraid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I'm using FIDO2 with a PC/SC smartcard (not : USB token !) to decrypt my device's root disk on NixOS. Enrolling my smartcard using `systemd-cryptenroll` works like a charm but in the initramfs, systemd won't find a FIDO2 device to decrypt my root disk.

The smartcard I'm using is a Token2 smartcard. I can confirm that everything works correctly if I use a Token2 USB token or a Yubikey instead of the PC/SC card. It's therefore definitely a smartcard-only issue.

### Steps to reproduce

1. `systemd-cryptenroll --pkcs11-token-uri=auto ...`
2. Add the nix configurations stated below to your system configuration
3. Reboot
4. `systemd-cryptsetup` won't discover your PC/SC FIDO2 token

### Expected behaviour

I expect nix to include PC/SC support including the `ccid` driver in the initrd when `boot.initrd.systemd.fido2.enable = true;` since there's no comment about FIDO2 lacking support for PC/SC in initrd.

Maybe we'd need an option such as `boot.initrd.systemd.pcscd.enable = true;` for people like me who use PC/SC in initrd.

### Screenshots

_No response_

### Relevant log output

 debug information
`systemd-cryptenroll --fido2-device=list`:
```console
PATH         MANUFACTURER PRODUCT                 COMPATIBLE RK CLIENTPIN UP UV ALWAYSUV
pcsc://slot0 PC/SC        Alcor Link AK9563 00 00 ✓          ✓  ✓         ✓  ✗  ✗

Legend: RK        → Resident key
        CLIENTPIN → PIN request
        UP        → User presence
        UV        → User verification
        AlwaysUV  → User verification Required
```
### Additional context

Not that's it relevant, but the smartcard reader is a Alcor Link AK9563. I'm using the ccid driver. I'm NOT using the smartcard over NFC.

Related systemd issues :
- https://github.com/systemd/systemd/issues/39533#issuecomment-4229754849

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11.20260928.7a0f122`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/vwg8qxg2c9hb7p2x2lzhi0vfgbpknwgz-nixpkgs/nixpkgs`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/568766
