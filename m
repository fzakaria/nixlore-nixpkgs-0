From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: set meta.pkgConfigModules
Date: Sun, 24 Aug 2025 14:14:58 +0000
Message-ID: <436445.rc2296679658@nixpkgs.nixlore.dev>
In-Reply-To: <436445.patch.801fad36ce3d@nixpkgs.nixlore.dev>
References: <436445@nixpkgs.nixlore.dev> <436445.patch.801fad36ce3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436445#discussion_r2296679658
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -126,6 +128,7 @@ stdenv.mkDerivation rec {
>        python-zstd = python3Packages.zstd;
>        haskell-zstd = haskellPackages.zstd;
>        haskell-hs-zstd = haskellPackages.hs-zstd;
> +      pkg-config = testers.hasPkgConfigModules { package = zstd; };

Same argument as in https://github.com/NixOS/nixpkgs/pull/436468/files#r2296679493, I think we should *at least* do the right thing for *this* test.
