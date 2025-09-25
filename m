From: "moinakb001" <moinakb001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: add python tools like clang-format-diff to clang-tools
Date: Thu, 25 Sep 2025 17:57:44 +0000
Message-ID: <444818.rc2379915286@nixpkgs.nixlore.dev>
In-Reply-To: <444818.rc2373209041@nixpkgs.nixlore.dev>
References: <444818@nixpkgs.nixlore.dev> <444818.rc2373209041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444818#discussion_r2379915286
X-GitHub-Login: moinakb001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
> @@ -41,6 +46,13 @@ stdenv.mkDerivation {
>        ln -s $out/bin/clangd $out/bin/$tool
>      done
>  
> +    for script in $pyscripts/share/clang/*; do
> +      if [[ -x "$script" ]]; then
> +        makeWrapper $script $out/bin/$(basename "$script") \

Updated
