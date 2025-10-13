From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 13 Oct 2025 16:52:40 +0000
Message-ID: <445672.rc2426853299@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2426279894@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2426279894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2426853299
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

Yes, exactly.
