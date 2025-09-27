From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: add python tools like clang-format-diff to clang-tools
Date: Sat, 27 Sep 2025 08:33:13 +0000
Message-ID: <444818.rc2383995835@nixpkgs.nixlore.dev>
In-Reply-To: <444818.patch.9f63884d844c@nixpkgs.nixlore.dev>
References: <444818@nixpkgs.nixlore.dev> <444818.patch.9f63884d844c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444818#discussion_r2383995835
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

Looking at the CMake files, these should already be getting installed to `${CMAKE_INSTALL_DATADIR}/clang`, so we should be able to just symlink to those, rather than installing duplicate copies, right?
