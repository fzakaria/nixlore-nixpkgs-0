From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 13 Oct 2025 12:57:58 +0000
Message-ID: <445672.rc2426279894@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2426279894
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -282,6 +285,55 @@ let
> [...]
>    '';
>  
> +  emulator = {
> +    path = stdenv.hostPlatform.emulator buildPackages;
> +    enable =
> +      isCross
> +      && stdenv.hostPlatform.emulatorAvailable buildPackages
> +      && (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)

I think this restriction to `-> aarch64-linux` should not be hardcoded. It could be an argument to the builder, with this as the default, so that we can override it downstream?

I really think we should look into enabling this for `pkgsStatic`, though - so we should try to lift the restriction.
