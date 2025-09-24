From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Wed, 24 Sep 2025 00:37:54 +0000
Message-ID: <445672.rc2373761182@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2373761182
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -277,6 +280,50 @@ let
> [...]
> +  hostTH = {
> +    enable =
> +      isCross
> +      && (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
> +      && !(builtins.elem pname [
> +        "iserv-proxy"
> +        "libiserv"
> +        "network"

This is a silly workaround to avoid infinite recursion.
The issue is that we don't know which packages need TH, so we always need `iserv-proxy` for the host. But then that package also has dependencies which would themselves need `iserv-proxy`. 
I think the real way to go about this is to build host `iserv-proxy` from the "original" package set without TH support, then have host TH support on the "real" package set.
How would I go about doing this without too much pain?
