From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxlint: 1.6.0 -> 1.12.0
Date: Tue, 05 Aug 2025 15:24:13 +0000
Message-ID: <431066.rc2254686280@nixpkgs.nixlore.dev>
In-Reply-To: <431066.rc2254649476@nixpkgs.nixlore.dev>
References: <431066@nixpkgs.nixlore.dev> <431066.rc2254649476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431066#discussion_r2254686280
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
> @@ -2,24 +2,26 @@
>    lib,
>    rustPlatform,
>    fetchFromGitHub,
> +  cmake,

Correct. On aarch64-darwin, attempting to build without cmake as a native build input fails with
```
error: failed to run custom build command for `libmimalloc-sys2 v0.1.50`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-oxlint-1.9.0.drv-0/source/target/release/build/libmimalloc-sys2-723f0c96363b8768/build-script-build` (exit status: 101)
  --- stdout
  <snip>
  running: cd "/private/tmp/nix-build-oxlint-1.9.0.drv-0/source/target/aarch64-apple-darwin/release/build/libmimalloc-sys2-b7d1a33676daa9de/out/build" && CMAKE_PREFIX_PATH="" LC_ALL="C" "cmake" "/private/tmp/nix-build-oxlint-1.9.0.drv-0/oxlint-1.9.0-vendor/libmimalloc-sys2-0.1.50/c_src/mimalloc" "-DCMAKE_OSX_ARCHITECTURES=arm64" "-DMI_BUILD_STATIC=ON" "-DMI_BUILD_OBJECT=OFF" "-DMI_BUILD_SHARED=OFF" "-DMI_BUILD_TESTS=OFF" "-DMI_OVERRIDE=OFF" "-DMI_SKIP_COLLECT_ON_EXIT=ON" "-DMI_DEBUG_FULL=OFF" "-DCMAKE_INSTALL_PREFIX=/private/tmp/nix-build-oxlint-1.9.0.drv-0/source/target/aarch64-apple-darwin/release/build/libmimalloc-sys2-b7d1a33676daa9de/out" "-DCMAKE_C_FLAGS= -ffunction-sections -fdata-sections -fPIC --target=arm64-apple-macosx -mmacosx-version-min=11.3" "-DCMAKE_C_COMPILER=/nix/store/yr2068d9m3nsc3g5gbjgj1n3fbr9rb89-clang-wrapper-19.1.7/bin/cc" "-DCMAKE_CXX_FLAGS= -ffunction-sections -fdata-sections -fPIC --target=arm64-apple-macosx -mmacosx-version-min=11.3" "-DCMAKE_CXX_COMPILER=/nix/store/yr2068d9m3nsc3g5gbjgj1n3fbr9rb89-clang-wrapper-19.1.7/bin/c++" "-DCMAKE_ASM_FLAGS= -ffunction-sections -fdata-sections -fPIC --target=arm64-apple-macosx -mmacosx-version-min=11.3" "-DCMAKE_ASM_COMPILER=/nix/store/yr2068d9m3nsc3g5gbjgj1n3fbr9rb89-clang-wrapper-19.1.7/bin/cc" "-DCMAKE_BUILD_TYPE=Release"

  --- stderr

  thread 'main' panicked at /private/tmp/nix-build-oxlint-1.9.0.drv-0/oxlint-1.9.0-vendor/cmake-0.1.54/src/lib.rs:1119:5:

  failed to execute command: No such file or directory (os error 2)
  is `cmake` not installed?
```
The `libmimalloc-sys2` dependency was brought into upstream by <https://github.com/oxc-project/oxc/commit/84fa5389a3df599294a0554fce1cb4d84b986526>. Its [docs](https://lib.rs/crates/libmimalloc-sys2) have this note for requirements:

> A C compiler is required for building [mimalloc](https://github.com/microsoft/mimalloc) with cargo.
