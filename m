From: "blurgyy" <blurgyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: libstdc++.so.6: cannot open shared object file when using bash tool
Date: Mon, 11 Aug 2025 04:10:30 +0000
Message-ID: <432051.c3173216652@nixpkgs.nixlore.dev>
In-Reply-To: <432051@nixpkgs.nixlore.dev>
References: <432051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3173216652
X-GitHub-Login: blurgyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delafthi

> [@jacobeulogio](https://github.com/jacobeulogio) if your change looks something along
>
> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> index 90868aea81..672c0bdcee 100644
> --- a/pkgs/by-name/op/opencode/package.nix
> +++ b/pkgs/by-name/op/opencode/package.nix
> @@ -1,7 +1,9 @@
>  {
>    lib,
> +  stdenv,
>    stdenvNoCC,
>    buildGoModule,
> +  autoPatchelfHook,
>    bun,
>    fetchFromGitHub,
>    models-dev,
> @@ -24,7 +26,7 @@
>      "x86_64-linux" = "bun-linux-x64";
>    };
>  in
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "opencode";
>    version = "0.4.1";
>    src = fetchFromGitHub {
> @@ -108,6 +110,7 @@
>    };
>
>    nativeBuildInputs = [
> +    autoPatchelfHook
>      bun
>      models-dev
>    ];
>
> then I think everything is ok.

This does not work.  I think the culprit is that it is not `opencode` throwing that error, but a prebuilt binary in some node package (I think it's `tree-sitter-bash` which provides ELF binaries of `bash`).  Therefore prepending LD_LIBRARY_PATH can work because the prebuilt `bash` binary can see this environment, but not setting the interpreter of `opencode` itself.

I can make opencode 4.1 work with the following overlay:
```nix
	opencodeFixOverlay = final: prev: {
	  opencode =
	    # REF: <https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3172569639>
	    prev.opencode.overrideAttrs (o: {
	      nativeBuildInputs = o.nativeBuildInputs or [ ] ++ [ final.makeWrapper ];
	      postFixup = ''
	        wrapProgram $out/bin/opencode \
	          --set LD_LIBRARY_PATH "${final.stdenv.cc.cc.lib}/lib"
	      '';
	    });
	};
```
