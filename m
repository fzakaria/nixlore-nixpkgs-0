From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: do not use makeFlagsArray
Date: Wed, 18 Nov 2026 19:10:15 +0000
Message-ID: <589967.rc4619381877@nixpkgs.nixlore.dev>
In-Reply-To: <589967.rc4617179508@nixpkgs.nixlore.dev>
References: <589967@nixpkgs.nixlore.dev> <589967.rc4617179508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589967#discussion_r4619381877
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix
> @@ -64,16 +64,16 @@ stdenv.mkDerivation {
> [...]
>    buildPhase = ''
>      runHook preBuild
> -    make cleanall -C support/xhpast $makeFlags "''${makeFlagsArray[@]}" -j $NIX_BUILD_CORES
> -    make xhpast   -C support/xhpast $makeFlags "''${makeFlagsArray[@]}" -j $NIX_BUILD_CORES
> +    make cleanall -C support/xhpast "''${makeFlags[@]}" -j $NIX_BUILD_CORES
> +    make xhpast   -C support/xhpast "''${makeFlags[@]}" -j $NIX_BUILD_CORES
>      runHook postBuild
>    '';

Actually, `cleanall` removes files that are committed to the repository - if I remove it in the `buildPhase` the results of the build change. I've put it in `preBuild` for now (as in `postInstall`) instead.
