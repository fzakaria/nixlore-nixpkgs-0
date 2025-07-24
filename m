From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 17:06:41 +0000
Message-ID: <428076.rc2229086827@nixpkgs.nixlore.dev>
In-Reply-To: <428076.rc2228728721@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.rc2228728721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2229086827
X-GitHub-Login: emilazy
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

I think that since the Nix team’s policy is to only support the latest version and the default version(s?) in Nixpkgs, `minimum` doesn’t make much sense at this point. But I do think putting 2.18 in `lib/minver.nix` makes sense as a “language, cache, etc. baseline” in lieu of a better versioning scheme for those. Maybe having a specific package alias for the baseline doesn’t make sense, though, if it’ll only be consumed by CI that can manually select what to use. That means `minver.nix` could drift from reality, but in the absence of actual Nix 2.18 it’s already a little fuzzy.
