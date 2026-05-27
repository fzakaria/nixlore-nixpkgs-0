From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Wed, 27 May 2026 13:55:37 +0000
Message-ID: <514323.rc3311250001@nixpkgs.nixlore.dev>
In-Reply-To: <514323.patch.f1be15e82a1c@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev> <514323.patch.f1be15e82a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#discussion_r3311250001
X-GitHub-Login: alyssais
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

If we have to wrap here anyway, maybe we should just move all the clang tool wrapping here and out of clang-tools, rather than doing it in two places?
