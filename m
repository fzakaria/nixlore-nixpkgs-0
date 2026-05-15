From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build on Darwin
Date: Fri, 15 May 2026 12:26:19 +0000
Message-ID: <515997.rc3248150680@nixpkgs.nixlore.dev>
In-Reply-To: <515997.patch.9b356320bb2b@nixpkgs.nixlore.dev>
References: <515997@nixpkgs.nixlore.dev> <515997.patch.9b356320bb2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515997#discussion_r3248150680
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/clang-base-path-from-cmake-compiler.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/clang-base-path-from-cmake-compiler.patch
> @@ -0,0 +1,208 @@
> [...]
> +Date: Sat, 2 May 2026 22:22:55 +0000
> +Subject: [PATCH 2/2] CMake: source clang_base_path from CMake-detected
> + compiler dir
> +
> +The clang_base_path argument fed to Chromium's build system is used to
> +invoke ${clang_base_path}/bin/clang++ when compiling chromium sources.
> +Since 695dd68f8 ("Optionally build using rust"), it has been derived
> +from QWELibClang_LLVM_BIN_PATH, which in turn is computed by running

This seems incorrect - https://github.com/qt/qtwebengine/commit/695dd68f8 does not reference the `QWELibClang...` variables at all and `QWELibClang_LLVM_BIN_PATH` is only introduced in the patch above. Maybe it happens like that indirectly, but if so, the way it's phrased isn't great.
