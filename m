From: "gen740" <gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Sun, 31 May 2026 07:34:12 +0000
Message-ID: <514323.rc3329870195@nixpkgs.nixlore.dev>
In-Reply-To: <514323.rc3311250001@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev> <514323.rc3311250001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#discussion_r3329870195
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -556,6 +556,14 @@ stdenvNoCC.mkDerivation {
> [...]
>  
> +  # This is used by C++20 modules support in cmake.
> +  + optionalString isClang ''
> +    if [ -e $ccPath/clang-scan-deps${exeSuffix} ]; then
> +      export clang="$out"
> +      wrap ${targetPrefix}clang-scan-deps ${../../development/compilers/llvm/common/clang-tools/wrapper} $ccPath/clang-scan-deps${exeSuffix}
> +    fi
> +  ''

I agree that doing the wrapping in two places is not ideal.

My concern is that `cc-wrapper` is not just a neutral place for shared wrapper logic; it is part of the compiler toolchain used by `stdenv`. So moving all clang tool wrapping there would affect the Clang `stdenv` surface/closure, and would make it less symmetric with the GCC `stdenv`.

I think `clang-scan-deps` is somewhat different from tools like `clangd`, `clang-format`, or `clang-tidy`, because it can be invoked by the build system as part of compilation, especially for C++20 modules. The latter are more developer-facing tools and are not part of the minimal build interface.

So I agree that we should avoid duplicating the wrapping logic, but I’m not sure moving all of `clang-tools` wrapping into `cc-wrapper` is the right boundary.
