From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia_113{,-bin}: init at 1.13.1
Date: Mon, 14 Sep 2026 07:08:43 +0000
Message-ID: <561865.rc4002897729@nixpkgs.nixlore.dev>
In-Reply-To: <561865.rc3984502647@nixpkgs.nixlore.dev>
References: <561865@nixpkgs.nixlore.dev> <561865.rc3984502647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561865#discussion_r4002897729
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/patches/1.13/0002-llvm-zlib-rpath.patch b/pkgs/development/compilers/julia/patches/1.13/0002-llvm-zlib-rpath.patch
> @@ -0,0 +1,26 @@
> [...]
> +--- a/deps/llvm.mk
> ++++ b/deps/llvm.mk
> +@@ -82,7 +82,7 @@ LLVM_EXPERIMENTAL_TARGETS :=
> + LLVM_CFLAGS :=
> + LLVM_CXXFLAGS :=
> + LLVM_CPPFLAGS :=
> +-LLVM_LDFLAGS := "-L$(build_shlibdir)" # hacky way to force zlib to be found when linking against libLLVM and sysroot is set
> ++LLVM_LDFLAGS := "-L$(build_shlibdir) -Wl,-rpath,$(build_shlibdir)" # hacky way to force zlib to be found when linking against libLLVM and sysroot is set

This too

> Thanks for catching that. You're right—I dropped the LLVM_LDFLAGS hunk entirely and kept only CMAKE_BUILD_RPATH,
> which correctly sets the build RPATH for intermediate tools like llvm-min-tblgen and builds cleanly.
