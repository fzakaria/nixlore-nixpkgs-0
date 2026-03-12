From: "Toboi" <Toboi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: Respect $CLANGD_FLAGS in wrapper
Date: Thu, 12 Mar 2026 10:57:56 +0000
Message-ID: <498874.rc2923818509@nixpkgs.nixlore.dev>
In-Reply-To: <498874.rc2923414531@nixpkgs.nixlore.dev>
References: <498874@nixpkgs.nixlore.dev> <498874.rc2923414531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498874#discussion_r2923818509
X-GitHub-Login: Toboi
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

That already was the intention, but obviously I missed some shell scripting intricacies. I think it is fixed now (and I tested the loop manually in the shell), but please have another look.
