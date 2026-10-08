From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opensubdiv: cleanup, fix build on CUDA 13
Date: Thu, 08 Oct 2026 19:39:09 +0000
Message-ID: <571724.rc4223370398@nixpkgs.nixlore.dev>
In-Reply-To: <571724.patch.284e0a0b80db@nixpkgs.nixlore.dev>
References: <571724@nixpkgs.nixlore.dev> <571724.patch.284e0a0b80db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571724#discussion_r4223370398
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensubdiv/cmake-config.patch b/pkgs/by-name/op/opensubdiv/cmake-config.patch
> @@ -2,12 +2,16 @@ diff --git a/opensubdiv-config.cmake.in b/opensubdiv-config.cmake.in
> [...]
>  -set_and_check(OpenSubdiv_INCLUDE_DIR "${PACKAGE_PREFIX_DIR}/@CMAKE_INSTALL_INCLUDEDIR@")
>  -set_and_check(OpenSubdiv_LIB_DIR "${PACKAGE_PREFIX_DIR}/@CMAKE_INSTALL_LIBDIR@")
>  +set(OpenSubdiv_INCLUDE_DIR "@CMAKE_INSTALL_FULL_INCLUDEDIR@")
>  +set(OpenSubdiv_LIB_DIR "@CMAKE_INSTALL_FULL_LIBDIR@")
> ++
> ++# The exported targets reference Threads::Threads (e.g. when built with CUDA)
> ++include(CMakeFindDependencyMacro)
> ++find_dependency(Threads)

This doesn't need to be conditional on when CUDA is used?
