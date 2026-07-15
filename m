From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_21: backport patch for selectiondag freeze condition miscompile
Date: Wed, 15 Jul 2026 11:48:35 +0000
Message-ID: <542049.rc3586948456@nixpkgs.nixlore.dev>
In-Reply-To: <542049.patch.f8a025c9646e@nixpkgs.nixlore.dev>
References: <542049@nixpkgs.nixlore.dev> <542049.patch.f8a025c9646e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542049#discussion_r3586948456
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -222,7 +222,19 @@ stdenv.mkDerivation (
> [...]
> +        # miscompilations around conditional poisions. This was exposed due to
> +        # Rust 1.97.0 exercising the involved code path heavily and generating
> +        # segfaulting code. The patch was made to LLVM 23, but the tests have
> +        # many conflicts, so we vendor a version-specific modified version.
> +        #
> +        # Rust issue: https://github.com/rust-lang/rust/issues/159035
> +        # LLVM issue: https://github.com/llvm/llvm-project/issues/208611
> +        # LLVM PR: https://github.com/llvm/llvm-project/pull/208683

Would be good to note that it should be applied to other versions too, just hasn't been here for expediency.
