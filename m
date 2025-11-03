From: "jemal" <jemal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang/cmake: scanning for modules fail
Date: Mon, 03 Nov 2025 20:44:49 +0000
Message-ID: <452260.c3482529458@nixpkgs.nixlore.dev>
In-Reply-To: <452260@nixpkgs.nixlore.dev>
References: <452260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452260#issuecomment-3482529458
X-GitHub-Login: jemal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the workaround to get `import std;` working with libc++ for CMake for me was:
> 
> libcxxStdenv.mkDerivation {
>   # skipped for brevity
>   nativeBuildInputs = [
>     ninja
>     cmake
>     clang-tools # to get the wrapped variant of clang-scan-deps
>   ];
>   hardeningDisable = [
>     "all" # error: using declaration referring to 'printf' with internal linkage cannot be exported
>   ];
> 
>   env.NIX_CFLAGS_COMPILE = toString [
>     "-stdlib=libc++" # clang++ -print-library-module-manifest-path
>     "-Wno-unused-command-line-argument" # silence the annoying warning
>     "-B${lib.getLib libcxx}/lib" # to find the `libc++.modules.json`, clang driver searches for libc++.a https://github.com/llvm/llvm-project/blob/b555c991e4208cd4829b2dfd0bcb8b2afd0c1292/clang/lib/Driver/Driver.cpp#L6618-L6650
>     "-isystem ${lib.getDev libcxx}/include/c++/v1" # for `__config` and other headers
>   ];
> }
> 
> I doubt any significant progress could be made without doing stuff upstream. I've outlined some of the issues that have to be resolved upstream to make this work without significant patching in nixpkgs: [llvm/llvm-project#120215 (comment)](https://github.com/llvm/llvm-project/issues/120215#issuecomment-3451469570).

Nice work, I've been trying to get `import std` to work for a few days to no avail. Thank you!
