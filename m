From: "gen740" <gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Sun, 31 May 2026 07:41:36 +0000
Message-ID: <514323.rc3329877294@nixpkgs.nixlore.dev>
In-Reply-To: <514323.rc3311250001@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev> <514323.rc3311250001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#discussion_r3329877294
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

Thinking about this more, maybe adding clang-scan-deps to cc-wrapper is premature for now.

The C++20 modules tooling boundary still seems somewhat unsettled, and CMake has added a way to explicitly select the dependency scanner tool. So even though requiring users to use clang-tools is less convenient, I’m leaning toward keeping that boundary for now and revisiting this once that CMake interface is usable for us.
