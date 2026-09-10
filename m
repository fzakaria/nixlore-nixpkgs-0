From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia_113{,-bin}: init at 1.13.1
Date: Thu, 10 Sep 2026 23:45:07 +0000
Message-ID: <561865.rc3984502647@nixpkgs.nixlore.dev>
In-Reply-To: <561865.r5173372858@nixpkgs.nixlore.dev>
References: <561865@nixpkgs.nixlore.dev> <561865.r5173372858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561865#discussion_r3984502647
X-GitHub-Login: NickCao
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

[P2] The LLVM linker flags are incorrectly quoted. Line 15 (/tmp/nixpkgs-review-561865/pkgs/development/compilers/julia/patches/1.13/0002-llvm-zlib-rpath.patch:15) puts quotes inside LLVM_LDFLAGS, which upstream already wraps in quotes when constructing -DCMAKE_EXE_LINKER_FLAGS. Shell parsing consequently produces separate arguments:
```
     -DCMAKE_EXE_LINKER_FLAGS=-L/build/…/usr/lib
     -Wl,-rpath,/build/…/usr/lib
```
The RPATH option goes to CMake, whose parser accepts it as a warning option, rather than to the linker. The separate CMAKE_BUILD_RPATH addition can mask this mistake. I would remove the linker-flags hunk and retain the CMake setting, subject to validation.
