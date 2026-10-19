From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Mon, 19 Oct 2026 09:04:23 +0000
Message-ID: <573885.rc4312036309@nixpkgs.nixlore.dev>
In-Reply-To: <573885.rc4277916394@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.rc4277916394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4312036309
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
> @@ -24,98 +24,140 @@
> [...]
> +      # License (a BSD-like license)":
> +      license = with lib.licenses; [
> +        mit
> +        ncsa
> +      ];
> +    };
> +  }
> +  # Kept conditional so that derivations for older LLVMs stay unchanged.

https://github.com/llvm/llvm-project/blob/llvmorg-20.1.8/openmp/runtime/cmake/LibompExports.cmake#L49
Logic and fix for this issue seems wrong. Writing to src/../exports was present as far back as at least 20.1.8.
