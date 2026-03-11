From: "Toboi" <Toboi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: Respect $CLANGD_FLAGS in wrapper
Date: Wed, 11 Mar 2026 14:28:37 +0000
Message-ID: <498874.rc2918744519@nixpkgs.nixlore.dev>
In-Reply-To: <498874.rc2918571340@nixpkgs.nixlore.dev>
References: <498874@nixpkgs.nixlore.dev> <498874.rc2918571340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498874#discussion_r2918744519
X-GitHub-Login: Toboi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
> @@ -46,6 +46,13 @@ for arg in "$@"; do
>    fi
>  done
>  
> +# clangd also takes arguments via $CLANGD_FLAGS, so we have to check those too
> +if [[ $(basename $0) == "clangd" ]]; then
> +  if [[ $CLANGD_FLAGS == *"--query-driver"* ]]; then

At first I tried this, but it got somewhat complex to cleanly handle edge cases with whitespaces inside of arguments, e.g. `CLANGD_FLAGS='--some-arg="example --query-driver"'`.
I assumed that the current approximation would be good enough. Do you think splitting the variable on whitespaces would suffice?
