From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 15 Sep 2026 15:26:10 +0000
Message-ID: <557896.rc4017312508@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc4013697780@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc4013697780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r4017312508
X-GitHub-Login: reckenrode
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

The patch is needed because otherwise the launcher will be installed to `$out/bin` during the build, but `$out` hasn’t been created yet, so it will fail. This patch is derived from our upstream patches. It’s easier to keep it as-is and do the copying in Nix.
