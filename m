From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 14:41:06 +0000
Message-ID: <428076.rc2228728721@nixpkgs.nixlore.dev>
In-Reply-To: <428076.patch.fa0cba1c398f@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.patch.fa0cba1c398f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2228728721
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

Yes, this is a bit odd, but:
- I can't set `minver` to "2.24.0", because lix will then fail to evaluate Nixpkgs.
- I can't set `minver` to "2.18.3" without changes here, because the `nix_2_18` attribute doesn't exist.

Maybe the proper solution is to track Nix and Lix minvers separately?

(also this part doesn't work, yet, it fails another part of CI)
