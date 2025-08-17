From: "abvvvvvvvv" <abvvvvvvvv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtw88: makes the whole system unstable
Date: Sun, 17 Aug 2025 17:28:01 +0000
Message-ID: <434356.c3194537504@nixpkgs.nixlore.dev>
In-Reply-To: <434356@nixpkgs.nixlore.dev>
References: <434356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434356#issuecomment-3194537504
X-GitHub-Login: abvvvvvvvv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it help?
```nix
#regardless
boot.blacklistedKernelModules = [ "rtl8xxxu" ];
  
#boot.extraModulePackages = [ config.boot.kernelPackages.rtw88 ];

boot.extraModulePackages = [ (config.boot.kernelPackages.rtw88.overrideAttrs (_: {
      patches = [ /etc/nixos/rtw88.diff ];
})) ];
```
```log
unpacking 1 channels...
building the system configuration...
these 7 derivations will be built:
  /nix/store/yjgkaylhnx19i1bzm9p10ap2kaf38p7v-rtw88-0-unstable-2025-08-09.drv
  /nix/store/zxmw6w3yzk17knkk38xwglnyglip68mm-linux-6.16-modules.drv
  /nix/store/r99jw5jgvkrgxyvf9wi6yjfw469q3hcw-linux-6.16-modules-shrunk.drv
  /nix/store/x2n4an9s7pxlymyyrag17gpbm5nfda55-closure-info.drv
  /nix/store/2d8mn9bfbqm6rfifs1n8481ckq00p40n-initrd-linux-6.16.drv
  /nix/store/wcah5v9y4znfx13iyxpwkbs2r6bkadaz-boot.json.drv
  /nix/store/wjlxbl0hcic3mxwl9f1zw55y47jhdpvn-nixos-system-nix-25.11pre844474.fbcf476f790d.drv
building '/nix/store/yjgkaylhnx19i1bzm9p10ap2kaf38p7v-rtw88-0-unstable-2025-08-09.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/8d3fv9z6sm4g10lilb8bj8y9ndi3jx4z-source
source root is source
Running phase: patchPhase
applying patch /nix/store/krrxwhzzgah7bn5xwjqkvwc740g8gl03-rtw88.diff
patching file led.c
Hunk #1 FAILED at 6.
Hunk #2 FAILED at 16.
Hunk #3 FAILED at 46.
3 out of 3 hunks FAILED -- saving rejects to file led.c.rej
error: builder for '/nix/store/yjgkaylhnx19i1bzm9p10ap2kaf38p7v-rtw88-0-unstable-2025-08-09.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/zxmw6w3yzk17knkk38xwglnyglip68mm-linux-6.16-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wjlxbl0hcic3mxwl9f1zw55y47jhdpvn-nixos-system-nix-25.11pre844474.fbcf476f790d.drv' failed to build
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
