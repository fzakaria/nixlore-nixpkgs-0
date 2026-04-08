From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Wed, 08 Apr 2026 13:51:52 +0000
Message-ID: <506489.rc3051792882@nixpkgs.nixlore.dev>
In-Reply-To: <506489.patch.85b05720d343@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev> <506489.patch.85b05720d343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489#discussion_r3051792882
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2102,6 +2102,63 @@ with haskellLib;
> [...]
> +    # given that the package violated PVP
> +    jailbreak = true;
> +    # 2026-04-03: patch to import constructor from Internal
> +    # https://github.com/haskell-beam/beam/pull/790
> +    patches = (drv.patches or [ ]) ++ [
> +      (pkgs.fetchpatch2 {
> +        name = "abstract-rowparser-to-internal";
> +        url = "https://github.com/haskell-beam/beam/commit/367f81b1cc3e1fcfa84fa09fe29941fcbf9dec99.patch";

Same question here.
