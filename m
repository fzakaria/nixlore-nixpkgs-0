From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm: drop a test on loongarch64
Date: Fri, 18 Jul 2025 07:31:05 +0000
Message-ID: <426088.rc2215245719@nixpkgs.nixlore.dev>
In-Reply-To: <426088.patch.9be70d9ad13e@nixpkgs.nixlore.dev>
References: <426088@nixpkgs.nixlore.dev> <426088.patch.9be70d9ad13e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426088#discussion_r2215245719
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -519,6 +519,14 @@ stdenv.mkDerivation (
> [...]
>          ''
> +      +
> +        # TODO: Why does this test fail on LoongArch64?
> +        optionalString stdenv.hostPlatform.isLoongArch64 ''
> +          substituteInPlace unittests/tools/llvm-exegesis/X86/SnippetRepetitorTest.cpp \
> +            --replace-fail \
> +              "TEST_F(X86SnippetRepetitorTest, Loop)" \
> +              "TEST_F(X86SnippetRepetitorTest, DISABLED_Loop)"

Has it been reported upstream?
