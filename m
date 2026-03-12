From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: Respect $CLANGD_FLAGS in wrapper
Date: Thu, 12 Mar 2026 09:42:11 +0000
Message-ID: <498874.rc2923414531@nixpkgs.nixlore.dev>
In-Reply-To: <498874.patch.b9ea8c225689@nixpkgs.nixlore.dev>
References: <498874@nixpkgs.nixlore.dev> <498874.patch.b9ea8c225689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498874#discussion_r2923414531
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
> @@ -40,7 +40,7 @@ buildcpluspath() {
>  # don't want to infect user-specified toolchain and headers with our stuff.
>  extendcpath=true
>  
> -for arg in "$@"; do
> +for arg in "$@" "${CLANGD_FLAGS:=}"; do

Don't we need to split it?  `"$@"` is special syntax that expands to multiple words, but here I think CLANGD_FLAGS will always be interpreted as a single word, so if it contains something else before --query-driver, it won't work, right?
