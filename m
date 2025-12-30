From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib-ng: 2.2.5 -> 2.3.2
Date: Tue, 30 Dec 2025 18:42:06 +0000
Message-ID: <474202.rc2653615768@nixpkgs.nixlore.dev>
In-Reply-To: <474202.rc2653573022@nixpkgs.nixlore.dev>
References: <474202@nixpkgs.nixlore.dev> <474202.rc2653573022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474202#discussion_r2653615768
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlib-ng/package.nix b/pkgs/by-name/zl/zlib-ng/package.nix
> @@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_INSTALL_PREFIX=/"
>      "-DBUILD_SHARED_LIBS=ON"
>      "-DINSTALL_UTILS=ON"
> +    # bin/ tools only get installed with enabled tests
> +    "-DBUILD_TESTING=ON"

Is it an upstream issue? `BUILD_TESTING` is enabled by default there:
https://github.com/zlib-ng/zlib-ng/blob/e2ecd2665b8ddf5eadae6925c0f0c2f2da86fed3/CMakeLists.txt#L52

It's `nixpkgs`-specific tweak to disable `BUILD_TESTING` by default: https://github.com/NixOS/nixpkgs/blob/ee889ba3c108edae7bb38a33a0fa33f318aa09e9/pkgs/by-name/cm/cmake/setup-hook.sh#L84.

The `zlib-ng` build system very explicitly treats those as test binaries:
```
$ git grep minigzip | fgrep CMakeLists
CMakeLists.txt:option(INSTALL_UTILS "Copy minigzip and minideflate during install" OFF)
CMakeLists.txt:add_feature_info(INSTALL_UTILS INSTALL_UTILS "Copy minigzip and minideflate during install")
test/CMakeLists.txt:add_executable(minigzip minigzip.c)
test/CMakeLists.txt:configure_test_executable(minigzip)
test/CMakeLists.txt:    target_link_libraries(minigzip zlib-ng-static)
test/CMakeLists.txt:    target_link_libraries(minigzip zlib-ng)
test/CMakeLists.txt:        set_source_files_properties(minigzip.c PROPERTIES COMPILE_DEFINITIONS BUFLEN=262144)
test/CMakeLists.txt:set(MINIGZIP_COMMAND ${CMAKE_CROSSCOMPILING_EMULATOR} $<TARGET_FILE:minigzip>)
test/CMakeLists.txt:    install(TARGETS minigzip minideflate
test/fuzz/CMakeLists.txt:    list(APPEND FUZZERS fuzzer_minigzip)
```
