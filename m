From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 15 Sep 2026 08:43:39 +0000
Message-ID: <557896.rc4013697780@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r4013697780
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/clang/gnu-install-dirs.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/clang/gnu-install-dirs.patch
> @@ -0,0 +1,95 @@
> [...]
> + 
> +-add_custom_command(OUTPUT ${LLVM_TOOLS_BINARY_DIR}/clang-deps-launcher.py
> +-  DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/clang-deps-launcher.py
> +-  COMMAND ${CMAKE_COMMAND} -E copy_if_different
> +-          "${CMAKE_CURRENT_SOURCE_DIR}/clang-deps-launcher.py"
> +-          "${LLVM_TOOLS_BINARY_DIR}/clang-deps-launcher.py"
> +-  COMMENT "Copy clang-deps-launcher.py..."
> +-  )

This seems like it's just copying clang-deps-launcher from the source dir to the binary dir, which... is what we want anyway? Maybe I'm misunderstanding this, and I guess it's more a question for the LLVM folks than for you, but does this custom command even do anything beyond the dependency expressed below?
