From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Wed, 18 Nov 2026 07:39:40 +0000
Message-ID: <589625.rc4610522614@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4610327061@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4610327061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4610522614
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -424,15 +457,32 @@ in
>            The kernel version must be at least 5.3 to use xz compression.
>          '';
>        }
> +      {
> +        assertion =
> +          lib.hasAttr "99-local" config.services.udev.rules

> Adding this, alongside changing all existing code, means the above warning can never apply because extraRules cannot be used.

I don't think that's the case. It's checking that the user did not specify _both_ `rules."99-local"` and `extraRules`. Of course, if any existing `rules."99-local"` entries apply to the system, and they are not changed to other names, then yes, the user can't use `extraRules`.
