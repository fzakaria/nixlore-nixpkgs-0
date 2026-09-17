From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haskell-language-server: patch ormolu bound to build with 9.14
Date: Thu, 17 Sep 2026 18:53:23 +0000
Message-ID: <564220.rc4040383481@nixpkgs.nixlore.dev>
In-Reply-To: <564220.patch.3cbcbea6a1ad@nixpkgs.nixlore.dev>
References: <564220@nixpkgs.nixlore.dev> <564220.patch.3cbcbea6a1ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564220#discussion_r4040383481
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -259,7 +259,17 @@ with haskellLib;
> [...]
> -          haskell-language-server = dontCheck super.haskell-language-server;
> +          haskell-language-server = lib.pipe super.haskell-language-server [
> +            dontCheck
> +            (appendPatch (
> +              pkgs.fetchpatch {
> +                # https://github.com/haskell/haskell-language-server/pull/5093 krank:ignore-line
> +                name = "bump-ormolu-bound.patch";
> +                url = "https://github.com/haskell/haskell-language-server/commit/107d0df544d606db0dab584bfd59319823c8e909.patch";

```suggestion
                url = "https://github.com/haskell/haskell-language-server/commit/cc51a0458cbfcf1e7d5524bde26e84a1f09b5fc1.patch";
```

Is the merged commit.
