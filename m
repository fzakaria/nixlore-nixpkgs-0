From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: add python tools like clang-format-diff to clang-tools
Date: Tue, 23 Sep 2025 19:02:51 +0000
Message-ID: <444818.rc2373209041@nixpkgs.nixlore.dev>
In-Reply-To: <444818.patch.9f63884d844c@nixpkgs.nixlore.dev>
References: <444818@nixpkgs.nixlore.dev> <444818.patch.9f63884d844c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444818#discussion_r2373209041
X-GitHub-Login: alyssais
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

Can we use the `wrapPythonPrograms` helper?
