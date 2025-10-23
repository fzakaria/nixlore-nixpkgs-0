From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Thu, 23 Oct 2025 15:28:39 +0000
Message-ID: <445668.rc2455623082@nixpkgs.nixlore.dev>
In-Reply-To: <445668.rc2455463476@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.rc2455463476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2455623082
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
> @@ -521,4 +526,7 @@ rec {
>            libffi
>          ];
>        });
> -}
> +  # AMD has a separate MLIR impl which we package under rocmPackages.rocmlir
> +  # It would be an error to rely on the original mlir package from this scope
> +  mlir = null;

Newly introduced, to me it made sense to include with introducing `overrideScope` usage here as it doesn't cause a rebuild. Without overrideScope there wasn't a way to enforce this.
