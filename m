From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {llvmPackages.{compiler-rt,libcxx,libunwind},windows.mingw_w64}: enable ARM64X
Date: Thu, 10 Dec 2026 12:06:41 +0000
Message-ID: <599956.rc4872008387@nixpkgs.nixlore.dev>
In-Reply-To: <599956.rc4871800891@nixpkgs.nixlore.dev>
References: <599956@nixpkgs.nixlore.dev> <599956.rc4871800891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599956#discussion_r4872008387
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -234,9 +251,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ++ lib.optionals (noSanitizers && lib.versionAtLeast release_version "19") [
>      (lib.cmakeBool "COMPILER_RT_BUILD_CTX_PROFILE" false)
>    ]
> +  # Build ARM64EC as ARM64X to support applications that want to build for ARM64X.
> +  ++ lib.optionals (stdenv.hostPlatform.isWindows && stdenv.hostPlatform.isEC) [
> +    (lib.cmakeFeature "CMAKE_ASM_FLAGS_INIT" "-marm64x")
> +    (lib.cmakeFeature "CMAKE_C_FLAGS_INIT" "-marm64x")
> +    (lib.cmakeFeature "CMAKE_CXX_FLAGS_INIT" "-marm64x")

I’m opting only to implement it by default in MinGW and LLVM to keep the change narrowly scoped. Most packages in Nixpkgs probably don’t need it due to the store.

DXVK is a special case because it needs to replace system libraries that will be used with both ARM64 and x86_64 applications and gets installed outside of the store.
