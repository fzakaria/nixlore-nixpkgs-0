From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: 2024-09-23 -> 2024-09-23-unstable-2026-03-20
Date: Fri, 17 Apr 2026 05:31:20 +0000
Message-ID: <507234.rc3098087013@nixpkgs.nixlore.dev>
In-Reply-To: <507234.patch.a97b34cda009@nixpkgs.nixlore.dev>
References: <507234@nixpkgs.nixlore.dev> <507234.patch.a97b34cda009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507234#discussion_r3098087013
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxotron/package.nix b/pkgs/by-name/fo/foxotron/package.nix
> @@ -17,48 +17,34 @@
> [...]
> -      --replace-fail "cmake_minimum_required(VERSION 3.2 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)" \
> -      --replace-fail "cmake_policy(VERSION 3.2)" "cmake_policy(VERSION 3.10)"
> -
> -    # Outdated vendored assimp, many warnings with newer compilers, too old for CMake option to control this
> -    # Note that this -Werror caused issues on darwin, so make sure to re-check builds there before removing this
> -    substituteInPlace externals/assimp/code/CMakeLists.txt \
> -      --replace-fail 'TARGET_COMPILE_OPTIONS(assimp PRIVATE -Werror)' ""
> +      --replace-fail "set(CMAKE_OSX_ARCHITECTURES x86_64)" ""

```suggestion
      --replace-fail "set(CMAKE_OSX_ARCHITECTURES x86_64)" ""
  ''
  # From glfw package
  + lib.optionalString stdenv.hostPlatform.isLinux ''
    substituteInPlace externals/glfw/src/wl_init.c \
      --replace-fail '"libdecor-0.so.0"' '"${lib.getLib libdecor}/lib/libdecor-0.so.0"' \
      --replace-fail '"libwayland-client.so.0"' '"${lib.getLib wayland}/lib/libwayland-client.so.0"' \
      --replace-fail '"libwayland-cursor.so.0"' '"${lib.getLib wayland}/lib/libwayland-cursor.so.0"' \
      --replace-fail '"libwayland-egl.so.1"' '"${lib.getLib wayland}/lib/libwayland-egl.so.1"' \
      --replace-fail '"libxkbcommon.so.0"' '"${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0"'
```
