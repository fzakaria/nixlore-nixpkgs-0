From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 18:53:39 +0000
Message-ID: <573885.rc4274947111@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.2d2884a4f059@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.2d2884a4f059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4274947111
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/default.nix b/pkgs/development/rocm-modules/default.nix
> @@ -136,6 +136,9 @@ let
>            ;
>        };
>  
> +      # rocblas_base is the raw per-arch builder; rocblas (default.nix) assembles the
> +      # per-arch Tensile shards into one joined output (see rocblas/default.nix).
> +      rocblas_base = self.callPackage ./rocblas/base.nix { };

Does this need similar restrictions on installing to composable_kernel_base?
