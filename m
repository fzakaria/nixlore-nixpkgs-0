From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: add python tools like clang-format-diff to clang-tools
Date: Tue, 30 Sep 2025 11:42:57 +0000
Message-ID: <444818.rc2391082145@nixpkgs.nixlore.dev>
In-Reply-To: <444818.rc2383995835@nixpkgs.nixlore.dev>
References: <444818@nixpkgs.nixlore.dev> <444818.rc2383995835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444818#discussion_r2391082145
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
> @@ -5,24 +5,36 @@
> [...]
>    installPhase = ''
>      runHook preInstall
>  
>      mkdir -p $out/bin
>  
> +    for script in $pyscripts/share/clang/*; do
> +      if [[ -x "$script" ]]; then
> +        cp $script $out/bin/$(basename "$script")

Yeah, exactly.  The Clang expression already installs the scripts to a dedicated output, so it looks like it's intended to work there.  If we can fix that, then we could just `ln -s ${clang.python}/bin/* $out/bin`.
