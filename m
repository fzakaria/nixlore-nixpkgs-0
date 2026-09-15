From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/installer/cd-dvd/iso-image: Make GRUB code more modular
Date: Tue, 15 Sep 2026 01:23:12 +0000
Message-ID: <563405.rc4011072540@nixpkgs.nixlore.dev>
In-Reply-To: <563405.patch.0ca982b8b5eb@nixpkgs.nixlore.dev>
References: <563405@nixpkgs.nixlore.dev> <563405.patch.0ca982b8b5eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563405#discussion_r4011072540
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -216,30 +217,53 @@ let
> [...]
>        ''
>      else
> -      "# No refind for ${targetArch}";
> +      "# No refind for ${efiTargetArch}";
>  
>    grubPkgs = if config.boot.loader.grub.forcei686 then pkgs.pkgsi686Linux else pkgs;
>  
> +  grubRoot = efiRoot;

Redundant for now, to be changed in #488831 to:

```suggestion
  grubRoot = if config.isoImage.makeChrpBootable then chrpRoot else efiRoot;
```
