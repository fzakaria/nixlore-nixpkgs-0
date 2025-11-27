From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use new combined memtest86plus binary
Date: Thu, 27 Nov 2025 08:55:47 +0000
Message-ID: <465509.rc2567664391@nixpkgs.nixlore.dev>
In-Reply-To: <465509.patch.fb05ac176a1f@nixpkgs.nixlore.dev>
References: <465509@nixpkgs.nixlore.dev> <465509.patch.fb05ac176a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465509#discussion_r2567664391
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -1014,7 +1014,7 @@ in
>        ]
>        ++ lib.optionals (config.boot.loader.grub.memtest86.enable && config.isoImage.makeBiosBootable) [
>          {
> -          source = "${pkgs.memtest86plus}/memtest.bin";
> +          source = "${pkgs.memtest86plus.efi}";

Don't need the string interpolation now? Also in other places
