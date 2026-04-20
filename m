From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Mon, 20 Apr 2026 06:25:14 +0000
Message-ID: <470035.rc3108654687@nixpkgs.nixlore.dev>
In-Reply-To: <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r3108654687
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,328 @@
> [...]
> +
> +    (lib.cmakeBool "LLVM_BUILD_TESTS" false)
> +    (lib.cmakeBool "LLVM_INCLUDE_TESTS" false)
> +    (lib.cmakeBool "MLIR_INCLUDE_TESTS" false)
> +    (lib.cmakeBool "SYCL_INCLUDE_TESTS" false)
> +
> +    (lib.cmakeFeature "LLVM_ENABLE_ZSTD" "FORCE_ON")
> +    (lib.cmakeBool "LLVM_USE_STATIC_ZSTD" true)

I assume that using regular `zstd` here and setting it to `false` is something you tested, and that doesn't work. Could you maybe expand on that in a comment?
