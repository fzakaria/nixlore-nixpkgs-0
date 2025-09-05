From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Fri, 05 Sep 2025 11:53:01 +0000
Message-ID: <440273.rc2324892174@nixpkgs.nixlore.dev>
In-Reply-To: <440273.patch.9b8a66c3a430@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.patch.9b8a66c3a430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2324892174
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
> @@ -22,42 +22,38 @@ runCommand "llvm-binutils-${version}"
> [...]
> -      mkdir -p $out/bin
> -      for prog in ${lld}/bin/*; do
> -        ln -s $prog $out/bin/${targetPrefix}$(basename $prog)
> -      done
> -      for prog in ${llvm}/bin/*; do
> -        ln -sf $prog $out/bin/${targetPrefix}$(basename $prog)
> -      done
> +  (''

I know that every other one of these `runCommand` strings has the parens, but I think that most places in the tree don't have it if it's not strictly needed (and it's not here and elsewhere in the PR)
