From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.llvm: avoid build directory references
Date: Fri, 15 Aug 2025 14:39:09 +0000
Message-ID: <430776.rc2279113510@nixpkgs.nixlore.dev>
In-Reply-To: <430776.rc2278455870@nixpkgs.nixlore.dev>
References: <430776@nixpkgs.nixlore.dev> <430776.rc2278455870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430776#discussion_r2279113510
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/llvm-config-reproducibility.patch b/pkgs/development/compilers/llvm/common/llvm/llvm-config-reproducibility.patch
> @@ -0,0 +1,15 @@
> [...]
> +@@ -55,8 +55,8 @@
> + string(REGEX MATCH "-std=[^ ]+" LLVM_C_STD_FLAG ${CMAKE_C_FLAGS})
> + 
> + # Use configure_file to create BuildVariables.inc.
> +-set(LLVM_SRC_ROOT ${LLVM_MAIN_SRC_DIR})
> +-set(LLVM_OBJ_ROOT ${LLVM_BINARY_DIR})
> ++set(LLVM_SRC_ROOT "/no-such-path")
> ++set(LLVM_OBJ_ROOT "/no-such-path")

I'm guessing no, because the paths are used when it detects that it's being used to link things from inside the build tree - precisely to make tests work without installing, lresumably. FWIW, Buildroot patches this out too, and we already hack up `llvm-config(1)` a bit in our `gnu-install-dirs.patch`.

Possibly they'd be open to it as an opt-in flag?
