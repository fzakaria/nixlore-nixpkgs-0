From: "moinakb001" <moinakb001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: add python tools like clang-format-diff to clang-tools
Date: Sat, 27 Sep 2025 08:54:02 +0000
Message-ID: <444818.rc2384006104@nixpkgs.nixlore.dev>
In-Reply-To: <444818.rc2383995835@nixpkgs.nixlore.dev>
References: <444818@nixpkgs.nixlore.dev> <444818.rc2383995835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444818#discussion_r2384006104
X-GitHub-Login: moinakb001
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

wrapPythonPrograms will hydrate the files anyway to put in the proper shebang. I'd rather keep the copy to avoid wrapPythonPrograms being wierd with dereferencing the symlink and writing to the file.
