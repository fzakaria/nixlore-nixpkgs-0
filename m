From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages=5Fgit:_22.0.0-unstable-2025-09-07_?= =?utf-8?q?->_22.0.0-unstable-2025-=E2=80=A6?=
Date: Mon, 15 Sep 2025 17:08:30 +0000
Message-ID: <443041.rc2349623162@nixpkgs.nixlore.dev>
In-Reply-To: <443041.rc2349611570@nixpkgs.nixlore.dev>
References: <443041@nixpkgs.nixlore.dev> <443041.rc2349611570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443041#discussion_r2349623162
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/22/clang/fix-cmake-install.patch b/pkgs/development/compilers/llvm/22/clang/fix-cmake-install.patch
> @@ -0,0 +1,23 @@
> [...]
> +-string(REPLACE "${CMAKE_CFG_INTDIR}" "." llvm_builddir "${LLVM_LIBRARY_DIR}")
> +-set(llvm_cmake_builddir "${llvm_builddir}/cmake/llvm")
> +-set(clang_cmake_builddir "${llvm_builddir}/cmake/clang")
> ++string(REPLACE "${CMAKE_CFG_INTDIR}" "." llvm_cmake_builddir "${LLVM_LIBRARY_DIR}")
> ++set(llvm_cmake_builddir "${llvm_cmake_builddir}/cmake/llvm")
> +
> + get_property(CLANG_EXPORTS GLOBAL PROPERTY CLANG_EXPORTS)
> + export(TARGETS ${CLANG_EXPORTS} FILE ${clang_cmake_builddir}/ClangTargets.cmake)

Sweet, I gave it an approval. I just rebased this PR so once that PR is merged, I'll bump this PR to use the merge rev of that PR.
