From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/installer/cd-dvd/iso-image: Make GRUB code more modular
Date: Tue, 15 Sep 2026 01:25:57 +0000
Message-ID: <563405.rc4011084474@nixpkgs.nixlore.dev>
In-Reply-To: <563405.patch.0ca982b8b5eb@nixpkgs.nixlore.dev>
References: <563405@nixpkgs.nixlore.dev> <563405.patch.0ca982b8b5eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563405#discussion_r4011084474
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -275,210 +299,256 @@ let
> [...]
> -        ${refind}
> -      '';
> +  # The GRUB (EFI) boot image.
> +  grubDir =
> +    let
> +      grubBuildPkg = pkgs.buildPackages.grub2_efi;
> +      grubHostPkg = grubPkgs.grub2_efi;
> +      grubBootName = "BOOT${lib.toUpper efiTargetArch}.EFI";

Redundant for now, to be changed in #488831 to:

```suggestion
      grubBuildPkg =
        if config.isoImage.makeChrpBootable then
          pkgs.buildPackages.grub2_ieee1275
        else
          pkgs.buildPackages.grub2_efi;
      grubHostPkg =
        if config.isoImage.makeChrpBootable then grubPkgs.grub2_ieee1275 else grubPkgs.grub2_efi;
      grubBootName =
        if config.isoImage.makeChrpBootable then
          chrpBootExecutable
        else
          "BOOT${lib.toUpper targetArch}.EFI";
```

(`chrpBootExecutable = "grub.elf"`, also used later in the source -> target bit)
