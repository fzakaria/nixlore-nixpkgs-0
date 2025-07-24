From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 16:29:49 +0000
Message-ID: <428076.rc2228997092@nixpkgs.nixlore.dev>
In-Reply-To: <428076.rc2228728721@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.rc2228728721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2228997092
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -234,21 +208,9 @@ lib.makeExtensible (
> [...]
> -        in
> -        if !self ? ${attribute} then
> -          throw "The minimum supported Nix version is ${minver} (declared in lib/minver.nix), but pkgs.nixVersions.${attribute} does not exist."
> -        else
> -          nix;
> +      # Lix has forked from Nix 2.18 and exposes its `builtins.nixVersion` as "2.18.3-lix".
> +      # Thus, this is technically the minimum supported nix version.
> +      minimum = pkgs.lix;

> Lix is never going to change builtins.nixVersion so "good luck. it should be observably identical at least until we have builtins.features"!

Ok, so we don't actually need a minimum version for Lix (at least not one based on `builtins.nixVersion`), but rather a "check if this is either suffixed with `-lix` *or* matches `minver.nix`". Does that make sense at this stage?
