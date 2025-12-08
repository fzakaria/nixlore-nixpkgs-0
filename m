From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/facter: add Intel IPU6 camera support
Date: Mon, 08 Dec 2025 09:15:22 +0000
Message-ID: <466808.c3625852170@nixpkgs.nixlore.dev>
In-Reply-To: <466808@nixpkgs.nixlore.dev>
References: <466808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466808#issuecomment-3625852170
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks fine, but somehow I am unable to rebuild the system configuration when removing the external modules and [switching to the pull request branch as Nixpkgs input URL](https://github.com/hfxbse/nixos-config/blob/a6e5959269c69a2afa3d06d722aec844134ad48d/flake.nix#L5) like so
>
> ```nix
> inputs = {
>   nixpkgs.url = "github:Mic92/nixpkgs?ref=facter-camera";
>   ...
> };
> ```
>
> ```
> building the system configuration...
> error:
>        … while calling the 'derivationStrict' builtin
>          at <nix/derivation-internal.nix>:37:12:
>            36|
>            37|   strict = derivationStrict drvAttrs;
>              |            ^
>            38|
> 
>        … while evaluating derivation 'nixos-system-ice-skate-26.05.20251201.cb6d783'
>          whose name attribute is located at /nix/store/bmc6yp84i66la5q62siw6bdlf69mg9dy-source/pkgs/stdenv/generic/make-derivation.nix:541:13
> 
>        … while evaluating attribute 'buildCommand' of derivation 'nixos-system-ice-skate-26.05.20251201.cb6d783'
>          at /nix/store/bmc6yp84i66la5q62siw6bdlf69mg9dy-source/nixos/modules/system/activation/top-level.nix:69:7:
>            68|       passAsFile = [ "extraDependencies" ];
>            69|       buildCommand = systemBuilder;
>              |       ^
>            70|
> 
>        … while evaluating the option `system.systemBuilderCommands':
> 
>        … while evaluating definitions from `/nix/store/bmc6yp84i66la5q62siw6bdlf69mg9dy-source/nixos/modules/system/boot/kernel.nix':
> 
>        … while evaluating the option `boot.initrd.systemd.storePaths."[definition 3-entry 37]".source':
> 
>        … while evaluating definitions from `/nix/store/bmc6yp84i66la5q62siw6bdlf69mg9dy-source/nixos/modules/system/boot/systemd/initrd.nix':
> 
>        … while evaluating the option `boot.initrd.systemd.contents."/etc/modules-load.d/nixos.conf".source':
> 
>        … while evaluating definitions from `/nix/store/bmc6yp84i66la5q62siw6bdlf69mg9dy-source/nixos/modules/system/boot/systemd/initrd.nix':
> 
>        … while evaluating the option `boot.initrd.systemd.contents."/etc/modules-load.d/nixos.conf".text':
> 
>        … while evaluating definitions from `/nix/store/bmc6yp84i66la5q62siw6bdlf69mg9dy-source/nixos/modules/system/boot/systemd/initrd.nix':
> 
>        … while evaluating the option `boot.initrd.kernelModules':
> 
>        … while evaluating definitions from `/nix/store/bmc6yp84i66la5q62siw6bdlf69mg9dy-source/nixos/modules/hardware/facter/graphics':
> 
>        … while evaluating the option `hardware.facter.detected.boot.graphics.kernelModules':
> 
>        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
> 
>        error: expected a string but found a list: [ "i915" ]
> ```
>
> I believe this is not caused by this PR directly? Did I misunderstand something on how to test this PR? I also reran `nixos-facter` to generate a new report to be sure but this issue persists. Other hosts configuration result in a similar error but with a different kernel module name inside the list. All config and and report file are in [my repository](https://github.com/hfxbse/nixos-config/tree/facter-upstream).

Sounds like I introduced a bug while upstreaming. Thanks for testing. I try to add a regression test for it.
