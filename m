From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: do not use makeFlagsArray
Date: Wed, 18 Nov 2026 16:15:46 +0000
Message-ID: <589967.rc4617179508@nixpkgs.nixlore.dev>
In-Reply-To: <589967.patch.afaa5a27dcb9@nixpkgs.nixlore.dev>
References: <589967@nixpkgs.nixlore.dev> <589967.patch.afaa5a27dcb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589967#discussion_r4617179508
X-GitHub-Login: RossSmyth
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

The cleanall target doesn't do anything since Nix starts in a fresh namespace every time. The whole buildPhase can be replaced. 
```suggestion
  makeFlags = [
    "-C" "support/xhpast"
  ];
  buildFlags = [ "xhpast" ];
```
