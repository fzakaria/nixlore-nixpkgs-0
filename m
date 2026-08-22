From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Sat, 22 Aug 2026 16:06:42 +0000
Message-ID: <478061.rc3836431916@nixpkgs.nixlore.dev>
In-Reply-To: <478061.rc3832969057@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev> <478061.rc3832969057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#discussion_r3836431916
X-GitHub-Login: ilkecan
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

>  error: attribute 'regression_src' missing

This should be fixable by `finalAttrs.passthru.regression_src.name`. `passthru` attributes are not directly available under `finalAttrs`; unlike the derivation itself, where they can be directly accessed.

> ... I want them to be both overridable and accessible even during the build, ...

Using the `passthru` option, one could still override `passthru.regression_src`, which will also change the main derivation. So both of your concerns should be satisfied.

In terms of what is the actual difference between adding those attributes to the derivation itself vs. `passthru` in this case, you avoid defining `regression_src` & `xyce_src` environment variables (and avoid polluting the build env). I am not aware of any other functional differences.
