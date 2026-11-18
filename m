From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: do not use makeFlagsArray
Date: Wed, 18 Nov 2026 16:19:24 +0000
Message-ID: <589967.rc4617231586@nixpkgs.nixlore.dev>
In-Reply-To: <589967.patch.afaa5a27dcb9@nixpkgs.nixlore.dev>
References: <589967@nixpkgs.nixlore.dev> <589967.patch.afaa5a27dcb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589967#discussion_r4617231586
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix
> @@ -64,16 +64,16 @@ stdenv.mkDerivation {
> [...]
> -    make cleanall -C support/xhpast $makeFlags "''${makeFlagsArray[@]}" -j $NIX_BUILD_CORES
> -    make xhpast   -C support/xhpast $makeFlags "''${makeFlagsArray[@]}" -j $NIX_BUILD_CORES
> +    make cleanall -C support/xhpast "''${makeFlags[@]}" -j $NIX_BUILD_CORES
> +    make xhpast   -C support/xhpast "''${makeFlags[@]}" -j $NIX_BUILD_CORES
>      runHook postBuild
>    '';
>  
>    installPhase = ''

This has less utility but regardless. At least with the makeflags defined above you can remove the cd from the make invocations.
```suggestion
  preInstall = ''
    mkdir -p "$out/bin" "$out/libexec"
  '';
  postInstall = ''
    make "''$makeFlags[@]" -j $NIX_BUILD_CORES cleanall
```
