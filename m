From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Thu, 19 Nov 2026 07:49:03 +0000
Message-ID: <589625.rc4625763483@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4610308032@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4610308032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4625763483
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udisks2.nix b/nixos/modules/services/hardware/udisks2.nix
> @@ -105,7 +105,7 @@ in
>  
>      services.udev.packages = [ cfg.package ];
>  
> -    services.udev.extraRules = lib.optionalString cfg.mountOnMedia ''
> +    services.udev.rules."99-local" = lib.optionalString cfg.mountOnMedia ''

We do not need to wait for that; if we simply don't deprecate the `extraRules` *now*, it can happen over time.
