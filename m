From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust_1_97: build against LLVM 22
Date: Fri, 07 Aug 2026 10:08:27 +0000
Message-ID: <544495.rc3735011811@nixpkgs.nixlore.dev>
In-Reply-To: <544495.patch.051c479d9ace@nixpkgs.nixlore.dev>
References: <544495@nixpkgs.nixlore.dev> <544495.patch.051c479d9ace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544495#discussion_r3735011811
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_97.nix b/pkgs/development/compilers/rust/1_97.nix
> @@ -25,25 +25,34 @@
> [...]
> +  # src/llvm-project submodule pins the rustc/22.1 branch; see the policy
> +  # note at the top of this file about matching upstream's LLVM). The
> +  # default llvmPackages (21) is too old: rustc codegen since 1.96 emits
> +  # llvm.experimental.vector.partial.reduce.add, which the X86 backend
> +  # lowers to AVX512-VNNI intrinsics (e.g. llvm.x86.avx512.vpdpwssd.512)
> +  # that LLVM 21 fails to instruction-select on baseline x86-64
> +  # ("Cannot select"); LLVM 22 lowers them correctly.
> +  # Drop this pin once the default llvmPackages reaches 22.

Who is this instruction addressed to? If it needs to be acted upon, I think we should at least add an evaluation warning to call the user to action.  If it doesn't need to be acted on, it shouldn't exist, or at least should be reworded to be information (e.g. "it should be safe to drop the pin...") rather than an instruction.
