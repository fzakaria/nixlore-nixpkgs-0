From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] models-dev: sdk-v0.0.5-unstable-2026-08-04 -> sdk-v0.0.5-unstable-2026-08-11
Date: Tue, 11 Aug 2026 15:17:01 +0000
Message-ID: <551519.rc3759236948@nixpkgs.nixlore.dev>
In-Reply-To: <551519.patch.09e380379bf5@nixpkgs.nixlore.dev>
References: <551519@nixpkgs.nixlore.dev> <551519.patch.09e380379bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551519#discussion_r3759236948
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
> @@ -7,75 +7,74 @@
> [...]
> -    rev = "183bea88e4c0e9922c81eddb3987d9edb3a640ed";
> -    hash = "sha256-h7GsDMuZFOzFVR0Yp3C0fEJAqQi0XLrC/hohMUKE6/8=";
> -  };
> +  node_modules =
> +    finalAttrs:
> +    stdenvNoCC.mkDerivation {
> +      pname = "${finalAttrs.pname}-node_modules";
> +      inherit (finalAttrs) version src;

You can set `__structuredAttrs` and `strictDeps` here too.
