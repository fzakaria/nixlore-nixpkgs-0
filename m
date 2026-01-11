From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: use structured attrs for hadrianFlags
Date: Sun, 11 Jan 2026 20:48:44 +0000
Message-ID: <475546.rc2680252993@nixpkgs.nixlore.dev>
In-Reply-To: <475546.patch.9e1e793038f9@nixpkgs.nixlore.dev>
References: <475546@nixpkgs.nixlore.dev> <475546.patch.9e1e793038f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475546#discussion_r2680252993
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

We can get rid of the Array variant here as well:


```suggestion
      $configureScript "''${configureFlags[@]}"
```
