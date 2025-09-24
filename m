From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-init: requires a modular kernel
Date: Wed, 24 Sep 2025 13:59:35 +0000
Message-ID: <445803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445803
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a Linux kernel does not have `/proc/sys/kernel/modprobe` due to having `CONFIG_MODULES=n` or unset in their Kconfig, then nixos-init will crash, where the traditional activation will not

 https://github.com/NixOS/nixpkgs/blob/d0c03e4c5abf82a3218e04b3eb90b566ec2ae5f1/pkgs/by-name/ni/nixos-init/src/activate.rs#L43-L55

The error you can observe if you built a non-modular kernel is as follows:

```
[  OK  ] Reached target Switch Root.
         Starting Switch Root...
initrd-init[224]: Failed to populate modprobe path with /nix/store/sivh663fa3pjz7mh8v8g5ilhl7kwvxr4-kmod-aarch64-unknown-linux-musl-31/bin/modprobe: No such file or directory (os error 2).
[FAILED] Failed to start Switch Root.
systemd[1]: Failed to start Switch Root..service' for details.
```

This is relevant to https://github.com/NixOS/nixpkgs/issues/428908

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445803
