From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Thu, 19 Nov 2026 11:48:55 +0000
Message-ID: <589625.rc4628266330@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4610327061@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4610327061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4628266330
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

> Why don't we just move `extraRules` content into the new `99-local` structure, so that both can coexist? The warning is enough to nudge people to modify their config, I think.

I thought I already did. If not, can you please clarify what you mean?
 
> The current assertion makes `extraRules` pretty much forbidden because most users will at least have some of the modules enabled that you migrated to the new `99-local` structure.

I assumed that the assertion was needed because `extraRules` and `rules."99-local"` wouldn't be merged properly (one of them would "win"). If that's wrong I should of course remove the assertion.
