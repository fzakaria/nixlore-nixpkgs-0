From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: more pkgsCross.ucrt64 fixes
Date: Mon, 13 Oct 2025 15:32:45 +0000
Message-ID: <449004.rc2426683114@nixpkgs.nixlore.dev>
In-Reply-To: <449004.rc2426553871@nixpkgs.nixlore.dev>
References: <449004@nixpkgs.nixlore.dev> <449004.rc2426553871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449004#discussion_r2426683114
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -355,7 +355,9 @@ let
>      # documentation) makes the GHC RTS able to load static libraries, which may
>      # be needed for TemplateHaskell. This solution was described in
>      # https://www.tweag.io/blog/2020-09-30-bazel-static-haskell
> -    lib.optionals enableRelocatedStaticLibs [
> +    #
> +    # Note `-fexternal-dynamic-refs` causes `undefined reference` errors when building GHC cross compiler for windows
> +    lib.optionals (enableRelocatedStaticLibs && !targetPlatform.isWindows) [

> If you opt-in to the thing, you should be able to try?

I think yes, because that's how it's done almost everywhere else.
