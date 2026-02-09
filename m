From: "ngkz" <ngkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/limine: missing signed bootloader for secure boot: /run/fwupd-efi/fwupdx64.efi.signed cannot be found
Date: Mon, 09 Feb 2026 09:15:22 +0000
Message-ID: <488664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488664
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Encountered this error when updating limine and secure boot enabled NixOS 25.11 on ThinkPad T14 Gen6 ILL.

```
~ ❯ fwupdmgr update                                                                                     1m 18s
╔══════════════════════════════════════════════════════════════════════════════╗
║ System Firmware を 0 から 0.1.08 にアップグレードしますか?                   ║
╠══════════════════════════════════════════════════════════════════════════════╣
║ Lenovo ThinkPad T14 Gen 6 System Firmware Version 1.08 （UEFI BIOS:1.08,     ║
║ ECP:1.08, MEFW:20.0.0.1538, PD Firmware:1.08, Thunderbolt Retimer            ║
║ Firmware:1.25.01.00）                                                        ║
║                                                                              ║
║ This stable release fixes the following issues:                              ║
║                                                                              ║
║ • Enable Wi-Fi 5GHz band for China area                                      ║
║ • Update includes a security fix.                                            ║
║ • Fixed an issue where Intel AMT is not disabled with Load setup default     ║
║ in BIOS Setup                                                                ║
║                                                                              ║
║ 損傷を避けるため、アップデート中は 21QGCTO1WW                                ║
║ を電源に接続したままにしておく必要があります。                               ║
╚══════════════════════════════════════════════════════════════════════════════╝
操作を実行しますか? [Y|n]: y
デバイスの応答を待っています…[***************************************]  1 分未満です…
missing signed bootloader for secure boot: /run/fwupd-efi/fwupdx64.efi.signed cannot be found
```

creating fwupdx64.efi.signed fixes this error
```
  # XXX nixpkgs bug
  systemd.services.fwupd-efi.script = lib.mkIf (config.boot.loader.limine.enable && config.boot.loader.limine.secureBoot.enable) (lib.mkForce ''
    fwupd_efi=(${config.services.fwupd.package.fwupd-efi}/libexec/fwupd/efi/fwupd*.efi)
    ${lib.getExe config.boot.loader.limine.secureBoot.sbctl} sign -o /run/fwupd-efi/$(basename "$fwupd_efi").signed "$fwupd_efi"
  '');
```

### Steps to reproduce

1. run `fwupdmgr update`

### Expected behaviour

no "fwupdx64.efi.signed cannot be found" error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 25.11 (Xantusia), 25.11.20260203.e576e3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/kgp2lkqawayipws2p64flyp06sgzzf0r-source`

### Notify maintainers

@johnrtitor @lzcunt @prince213 @programmerlexi @ryand56


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488664
