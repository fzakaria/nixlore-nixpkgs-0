From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Wed, 18 Nov 2026 07:34:46 +0000
Message-ID: <589625.rc4610483623@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4610308032@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4610308032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4610483623
X-GitHub-Login: l0b0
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

If I understand correctly, the current solution has the advantage that it changes nothing for the end user - they still get the same setting in the same file. And I'd rather not spend several days renaming 50-odd files and getting feedback from 50+ package maintainers to get this through.
