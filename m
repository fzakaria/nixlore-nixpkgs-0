From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Wed, 15 Jul 2026 12:57:52 +0000
Message-ID: <540767.rc3587405280@nixpkgs.nixlore.dev>
In-Reply-To: <540767.patch.7ba3541ff016@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev> <540767.patch.7ba3541ff016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#discussion_r3587405280
X-GitHub-Login: jbedo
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

Splitting on `OR` could be moved to the R side with a list stored in the JSON. Maybe marginally more efficient with a smaller json and less processing nix side.
