From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Mon, 19 Oct 2026 09:44:51 +0000
Message-ID: <573885.rc4312372619@nixpkgs.nixlore.dev>
In-Reply-To: <573885.rc4277916394@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.rc4277916394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4312372619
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

Looks like the `runtimes` change is a problem on master. https://hydra.nixos.org/build/339813014. The exports problem is something specific to rocm as that code path is normally disabled. https://github.com/llvm/llvm-project/blob/03e570bd8d3b3a7947ab2d89a0943d48a99abcef/openmp/runtime/CMakeLists.txt#L160
