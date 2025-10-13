From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 13 Oct 2025 12:59:06 +0000
Message-ID: <445672.rc2426283526@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2373761182@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2373761182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2426283526
X-GitHub-Login: wolfgangwalther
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

If the generic builder has an argument for whether to enable the emulator, then these packages could have overrides in `configuration-nix.nix` or so, to disable that here.
