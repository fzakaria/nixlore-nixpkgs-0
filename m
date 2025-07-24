From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 16:57:43 +0000
Message-ID: <428076.rc2229064193@nixpkgs.nixlore.dev>
In-Reply-To: <428076.rc2228728721@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.rc2228728721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2229064193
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

OK, so what you're saying essentially means that we should get rid of the concept of `nixVersions.minimum` entirely. We should hand-select the versions we'd like to test instead.

That's because if we do the "does your nix support all features that we need?" approach to checking on the entrypoint, then we can't flip this concept around. We can't magically build a nix version "with the minimal feature set" by disabling all *other* features and test with that in CI.
