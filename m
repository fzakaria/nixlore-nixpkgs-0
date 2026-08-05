From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add MODULE_DECOMPRESS to common-config.nix
Date: Wed, 05 Aug 2026 06:12:10 +0000
Message-ID: <546157.c5188236153@nixpkgs.nixlore.dev>
In-Reply-To: <546157@nixpkgs.nixlore.dev>
References: <546157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546157#issuecomment-5188236153
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this broke linuxPackages.openafs, requiring

```diff
-    xz -f ${modDestDir}/libafs.ko
+    xz --check=crc32 --lzma2=dict=1MiB -f ${modDestDir}/libafs.ko
```

- #549401

Other kernel module packages may require similar adjustments.

```
pkgs/by-name/ch/chipsec/package.nix:      xz -k chipsec.ko
pkgs/by-name/ch/chipsec/package.nix:      install -Dm444 chipsec.ko.xz $out/lib/modules/${kernel.modDirVersion}/chipsec.ko.xz
pkgs/by-name/op/openafs/module.nix:    xz -f ${modDestDir}/libafs.ko
pkgs/os-specific/linux/ena/default.nix:    xz $dest/ena.ko
```

Cc @JohnAZoidberg @erdnaxe @staslyakhov (chipsec), 
@sielicki @arianvp (ena).
