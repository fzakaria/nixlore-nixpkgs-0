From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell.compiler.ghc{96,98,=E2=80=A6}:_drop_obs?= =?utf-8?q?olete_workaround_on_darwin?=
Date: Fri, 15 May 2026 06:30:55 +0000
Message-ID: <520191.rc3246327925@nixpkgs.nixlore.dev>
In-Reply-To: <520191.patch.9adad4824385@nixpkgs.nixlore.dev>
References: <520191@nixpkgs.nixlore.dev> <520191.patch.9adad4824385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520191#discussion_r3246327925
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -854,10 +854,13 @@ stdenv.mkDerivation (
> [...]
> -    ''
> +    # Fixed in 9.6.2, 9.8.2 and >= 9.10. Of our packaged GHCs, only 9.4.8 is affected.
> +    +
> +      lib.optionalString (lib.versionOlder version "9.6" && stdenv.targetPlatform.linker == "cctools")
> +        ''
> +          export InstallNameToolCmd=$INSTALL_NAME_TOOL
> +          export OtoolCmd=$OTOOL
> +        ''

Given that we don't build anything older than 9.6 with hadrian, this would be dead code, right?
