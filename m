From: "moinakb001" <moinakb001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: add python tools like clang-format-diff to clang-tools
Date: Sat, 27 Sep 2025 11:53:34 +0000
Message-ID: <444818.rc2384099519@nixpkgs.nixlore.dev>
In-Reply-To: <444818.rc2383995835@nixpkgs.nixlore.dev>
References: <444818@nixpkgs.nixlore.dev> <444818.rc2383995835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444818#discussion_r2384099519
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

What do you mean "default install location"? There's a python output that is generated in the clang-unwrapped derivation, and that's where all these scripts are stored. Copies are not made, aside from the one in $out/bin as above. Are you suggesting to do the wrapPythonScripts directly in clang-unwrapped.python?
