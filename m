From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.llvm: avoid build directory references
Date: Fri, 15 Aug 2025 07:29:53 +0000
Message-ID: <430776.rc2278455870@nixpkgs.nixlore.dev>
In-Reply-To: <430776.patch.12d57950ec6b@nixpkgs.nixlore.dev>
References: <430776@nixpkgs.nixlore.dev> <430776.patch.12d57950ec6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430776#discussion_r2278455870
X-GitHub-Login: alyssais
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

Do you think they'd accept a patch to disable embedding this upstream?
