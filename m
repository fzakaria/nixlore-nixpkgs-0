From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs-kernel: invalid variable name: `KERNEL_KCFLAGS+'
Date: Tue, 01 Sep 2026 18:13:08 +0000
Message-ID: <473637.c5498332999@nixpkgs.nixlore.dev>
In-Reply-To: <473637@nixpkgs.nixlore.dev>
References: <473637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473637#issuecomment-5498332999
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one use `kernelPackagesExtensions` like [`pythonPackagesExtensions`](https://github.com/NixOS/nixpkgs/blob/98132713e90246fed837ddb78f0bd1463d035811/doc/languages-frameworks/python.section.md#how-to-override-a-python-package-for-all-python-versions-using-extensions-how-to-override-a-python-package-for-all-python-versions-using-extensions) so `configureFlags` of both `config.boot.zfs.modulePackage` and `config.boot.kernelPackages.${config.boot.zfs.package.kernelModuleAttribute}` are changed:
```nix
nixpkgs.overlays = lib.mkIf (extraMakeFlags != [ ]) [
  (_: prev: {
    kernelPackagesExtensions = prev.kernelPackagesExtensions ++ [
      # https://github.com/NixOS/nixpkgs/blob/5dfba6236110080a54247d6460bc2ff5dda939cc/pkgs/top-level/linux-kernels.nix#L668
      (
        _: prev:
        let
          pkgName = config.boot.zfs.package.kernelModuleAttribute; # https://github.com/NixOS/nixpkgs/blob/fd1462031fdee08f65fd0b4c6b64e22239a77870/nixos/modules/tasks/filesystems/zfs.nix#L22
        in
        {
          ${pkgName} = prev.${pkgName}.overrideAttrs (prev: {
            configureFlags = lib.filter (i: !(lib.hasInfix "+=" i)) prev.configureFlags;
          });
        }
      )
    ];
  })
];
```
