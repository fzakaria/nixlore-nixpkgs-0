From: "railwhale" <railwhale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: fix conflict with `readOnlyPkgs`
Date: Wed, 29 Oct 2025 10:26:16 +0000
Message-ID: <456076.c3460781544@nixpkgs.nixlore.dev>
In-Reply-To: <456076@nixpkgs.nixlore.dev>
References: <456076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456076#issuecomment-3460781544
X-GitHub-Login: railwhale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found a way to check if `readOnlyPkgs` is enabled, using `options` rather than `config`, so it doesn't hit an infrec:
```nix
nixpkgs =
  lib.optionalAttrs
    (config.hardware.facter.report.system or null != null && !options.nixpkgs.hostPlatform.readOnly)
    {
      hostPlatform = lib.mkDefault config.hardware.facter.report.system;
    };
```

But now I'm running into issues with the factor modules while trying to test this; I get errors like this for disk and keyboard:
```nix
       … while evaluating the option `boot.initrd.systemd.storePaths."[definition 3-entry 56]".source':

       … while evaluating definitions from `/nix/store/6zdykv8fmyx2yz12lnwhm1cc4hm9f39r-source/nixos/modules/system/boot/systemd/initrd.nix':

       … while evaluating the option `boot.initrd.systemd.contents."/lib".source':

       … while evaluating definitions from `/nix/store/6zdykv8fmyx2yz12lnwhm1cc4hm9f39r-source/nixos/modules/system/boot/systemd/initrd.nix':

       … while evaluating the option `boot.initrd.availableKernelModules':

       … while evaluating definitions from `/nix/store/6zdykv8fmyx2yz12lnwhm1cc4hm9f39r-source/nixos/modules/hardware/facter/disk.nix':

       … while evaluating the option `hardware.facter.detected.boot.disk.kernelModules':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a string but found a list: [ "nvme" ]
```
...but when I looked in the modules at [`/nixos/modules/hardware/facter/disk.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/facter/disk.nix) and [`/nixos/modules/hardware/facter/keyboard.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/facter/keyboard.nix), they both have `type = lib.types.listOf lib.types.str;`, so I don't understand where the error is coming from.

When I disable those modules, I can build a system with a facter report and `readOnlyPkgs`.
