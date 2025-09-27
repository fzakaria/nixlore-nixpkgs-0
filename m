From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: add python tools like clang-format-diff to clang-tools
Date: Sat, 27 Sep 2025 11:48:31 +0000
Message-ID: <444818.rc2384097529@nixpkgs.nixlore.dev>
In-Reply-To: <444818.rc2383995835@nixpkgs.nixlore.dev>
References: <444818@nixpkgs.nixlore.dev> <444818.rc2383995835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444818#discussion_r2384097529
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

There certainly seems to be.  Your current solution will install two copies of the scripts.  One copy, in /bin, will have correct shebangs.  The other copy, in the default install location, will not.

My suggestion is to do something like the following:

```sh
wrapPythonProgramsIn $out/share/clang "$out $pythonPath"
ln -s $out/share/clang/* $out/bin # (or maybe you still need to exclude non-executable files)
```

With this method, we don't have duplicate copies of the same script installed, where one of those copies doesn't even work.
