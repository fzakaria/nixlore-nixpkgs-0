From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: allow configuring gmp when cross compiling
Date: Sun, 18 Jan 2026 10:33:01 +0000
Message-ID: <481162.rc2702293970@nixpkgs.nixlore.dev>
In-Reply-To: <481162.patch.b6af0dc28ee0@nixpkgs.nixlore.dev>
References: <481162@nixpkgs.nixlore.dev> <481162.patch.b6af0dc28ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481162#discussion_r2702293970
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -311,6 +313,7 @@
>    enableUnregisterised ? false,
>  }:
>  
> +assert !enableNativeBignum -> !stdenv.targetPlatform.isStatic;

As expressed, we shouldn't enforce this.
