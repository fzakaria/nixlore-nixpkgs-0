From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Wed, 18 Nov 2026 07:13:45 +0000
Message-ID: <589625.rc4610308032@nixpkgs.nixlore.dev>
In-Reply-To: <589625.r5952188643@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.r5952188643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4610308032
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

It'd be nice to name and order these rules better while we're at it. I'd rather keep the deprecation and let downstream modules decide what makes sense (though yeah, that'd result in a lot of warnings for users so maybe it shouldn't be deprecated via warnings just yet).
