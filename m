From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ubootOrangePi5Ultra: init at 2025.10
Date: Thu, 19 Feb 2026 00:18:36 +0000
Message-ID: <491923.rc2825050774@nixpkgs.nixlore.dev>
In-Reply-To: <491923.patch.73108ee531d0@nixpkgs.nixlore.dev>
References: <491923@nixpkgs.nixlore.dev> <491923.patch.73108ee531d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491923#discussion_r2825050774
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -517,6 +517,19 @@ in
>      ];
>    };
>  
> +  ubootOrangePi5Ultra = buildUBoot {
> +    defconfig = "orangepi-5-ultra-rk3588_defconfig";
> +    extraMeta.platforms = [ "aarch64-linux" ];
> +    BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";

For futureproofing it would be nice to have these env variables inside `env = { ... }`, cf. https://github.com/NixOS/nixpkgs/pull/488544
