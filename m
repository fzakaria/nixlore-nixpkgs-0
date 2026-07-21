From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs-kernel: invalid variable name: `KERNEL_KCFLAGS+'
Date: Tue, 21 Jul 2026 18:21:11 +0000
Message-ID: <473637.c5037550911@nixpkgs.nixlore.dev>
In-Reply-To: <473637@nixpkgs.nixlore.dev>
References: <473637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473637#issuecomment-5037550911
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hotfix:
```nix
boot.zfs.modulePackage = # https://github.com/NixOS/nixpkgs/issues/473637#issuecomment-5037550911
  config.boot.kernelPackages.${config.boot.zfs.package.kernelModuleAttribute}.overrideAttrs # https://github.com/NixOS/nixpkgs/blob/fd1462031fdee08f65fd0b4c6b64e22239a77870/nixos/modules/tasks/filesystems/zfs.nix#L22
    (prev: {
      configureFlags = lib.filter (i: !(lib.hasInfix "+=" i)) prev.configureFlags;
    });
```
