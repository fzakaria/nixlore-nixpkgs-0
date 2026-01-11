From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: use structured attrs for hadrianFlags
Date: Sun, 11 Jan 2026 21:04:29 +0000
Message-ID: <475546.rc2680279580@nixpkgs.nixlore.dev>
In-Reply-To: <475546.rc2680252993@nixpkgs.nixlore.dev>
References: <475546@nixpkgs.nixlore.dev> <475546.rc2680252993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475546#discussion_r2680279580
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -801,8 +797,9 @@ stdenv.mkDerivation (
>        export InstallNameToolCmd=$INSTALL_NAME_TOOL
>        export OtoolCmd=$OTOOL
>      ''
> +    # Replicate configurePhase
>      + ''
> -      $configureScript $configureFlags "''${configureFlagsArray[@]}"
> +      $configureScript "''${configureFlags[@]}" "''${configureFlagsArray[@]}"

Pushed that change.
