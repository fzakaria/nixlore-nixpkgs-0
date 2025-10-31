From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd/iso-image: include memtest86+ in grub menu
Date: Fri, 31 Oct 2025 04:28:31 +0000
Message-ID: <456817.rc2480134846@nixpkgs.nixlore.dev>
In-Reply-To: <456817.patch.dcb0423368ae@nixpkgs.nixlore.dev>
References: <456817@nixpkgs.nixlore.dev> <456817.patch.dcb0423368ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456817#discussion_r2480134846
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -466,6 +466,11 @@ let
>            echo "If you see this message, your EFI system doesn't support this feature."
>            echo ""
>          }
> +        ${lib.optionalString config.boot.loader.grub.memtest86.enable ''
> +          menuentry 'Memtest86+' {
> +            linux (\$root)/boot/memtest.bin ${toString config.boot.loader.grub.memtest86.params}
> +          }
> +        ''}

I'd put this above the "Firmware Setup" menu. Feels to me like "Firmware Setup" and "Shutdown" should be logically grouped together as system level functions.
