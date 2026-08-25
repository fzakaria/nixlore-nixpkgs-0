From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Tue, 25 Aug 2026 20:11:21 +0000
Message-ID: <549823.rc3856905593@nixpkgs.nixlore.dev>
In-Reply-To: <549823.patch.3231d1ea41e9@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev> <549823.patch.3231d1ea41e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823#discussion_r3856905593
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -66,6 +100,23 @@ let
> [...]
> +      preBuild = ''
> +        name=opt
> +      '';
> +      replacements = {
> +        inherit (stdenv) shell;
> +        opt = lib.getExe' llvmPackages.llvm "opt";
> +      };
> +    })

Is this `subopt` script really needed? IIRC it was only required for GHC 9.0.2 or something - does building GHC fail without it?
