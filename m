From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Thu, 16 Jul 2026 09:21:15 +0000
Message-ID: <540767.rc3594169469@nixpkgs.nixlore.dev>
In-Reply-To: <540767.rc3587405280@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev> <540767.rc3587405280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#discussion_r3594169469
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -70,6 +75,20 @@ let
> [...]
> +          # Unlimited license
> +          else if spdx == "" then
> +            lib.licenses.free
> +          # Known license
> +          else
> +            lib.getLicenseFromSpdxIdOr spdx (
> +              lib.licenses.OR (
> +                lib.map (x: lib.getLicenseFromSpdxIdOr x licenseMap.${x}) (lib.splitString " OR " spdx)

We probably could, but I will be away from my computer for the next ~2 weeks on a holiday trip, so it would be nice if someone else could implement it in that time.
