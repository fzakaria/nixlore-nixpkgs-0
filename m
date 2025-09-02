From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Tue, 02 Sep 2025 20:05:51 +0000
Message-ID: <439700.rc2317044266@nixpkgs.nixlore.dev>
In-Reply-To: <439700.rc2317024946@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev> <439700.rc2317024946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#discussion_r2317044266
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -959,7 +970,13 @@ in
>                source = cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile;
>                target = "/boot/" + cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile;
>              }
> -          ])
> +          ]
> +          ++ lib.optionals config.boot.loader.efi.installDeviceTree [

Oops, good eye. Fixed.
