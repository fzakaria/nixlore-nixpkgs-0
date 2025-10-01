From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] rocmPackages: clean up, reduce closure sizes
Date: Wed, 01 Oct 2025 08:56:52 +0000
Message-ID: <444860.rc2393900649@nixpkgs.nixlore.dev>
In-Reply-To: <444860.patch.6fb5f7ac2e1d@nixpkgs.nixlore.dev>
References: <444860@nixpkgs.nixlore.dev> <444860.patch.6fb5f7ac2e1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444860#discussion_r2393900649
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
> @@ -141,40 +134,62 @@ let
> [...]
> -        sed -i 's|set(CLANG_INCLUDE_DIRS.*$|set(CLANG_INCLUDE_DIRS "${cc.dev}/include")|g' $out/lib/cmake/clang/ClangConfig.cmake
> -        ${lib.getExe rdfind} -makesymlinks true $out/ # create links *within* the sysroot to save space
> +        ${lib.getExe rdfind} -makesymlinks true ${
> +          builtins.concatStringsSep " " (map (x: "${x}/lib") paths)
> +        } $out/ # create links *within* the sysroot to save space
> +
> +        for i in $(cat $linkPathsPath); do
> +          ${lndir}/bin/lndir -silent $i $out

`${lib.getExe lndir}`?
