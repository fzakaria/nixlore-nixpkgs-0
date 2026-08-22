From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Sat, 22 Aug 2026 15:33:29 +0000
Message-ID: <478061.rc3836369157@nixpkgs.nixlore.dev>
In-Reply-To: <478061.rc3832969057@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev> <478061.rc3832969057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#discussion_r3836369157
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
> @@ -61,16 +71,19 @@ let
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "xyce";
>    inherit version;
>  
> +  inherit xyce_src;
> +  inherit regression_src;
> +

The issue here is that I want them to be both overridable and accessible even during the build, see the references to finalAttrs.xyce_src and finalAttrs.regression_src: passthru doesn't appear to work for this:

```nix
  passthru = {
    inherit xyce_src;
    inherit regression_src;
  };
```
```
 error: attribute 'regression_src' missing
       at /home/donn/Code/nixpkgs/pkgs/by-name/xy/xyce/package.nix:167:42:
          166|   + ''
          167|     TEST_ROOT="$(pwd)/../../${finalAttrs.regression_src.name}"
             |                                          ^
          168|
```

I do have a solution here that I don't like very much:

```nix
let regression_src = lib.elemAt finalAttrs.srcs 1; in
```
