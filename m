From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unconditionally apply GHC patches waiting on upstream developments
Date: Sat, 25 Oct 2025 09:28:43 +0000
Message-ID: <455401.rc2462688940@nixpkgs.nixlore.dev>
In-Reply-To: <455401.rc2462682359@nixpkgs.nixlore.dev>
References: <455401@nixpkgs.nixlore.dev> <455401.rc2462682359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455401#discussion_r2462688940
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -271,8 +259,20 @@
>          })
>        ]
>  
> -      # Missing ELF symbols
> -      ++ lib.optionals stdenv.targetPlatform.isAndroid [
> +      # Unconditionally applied while we wait for upstream developments
> +      # (issue/fix/merge/release) to inform specific guards

I think it is fine to just have this without comment or briefly state it hasn't been released yet. I assume the patch is in GHC HEAD, so you could also update `ghcHEAD` and base it of the `ghcHEAD` version.
