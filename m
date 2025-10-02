From: "moinakb001" <moinakb001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: add python tools like clang-format-diff to clang-tools
Date: Thu, 02 Oct 2025 15:46:47 +0000
Message-ID: <444818.rc2399272462@nixpkgs.nixlore.dev>
In-Reply-To: <444818.rc2393717082@nixpkgs.nixlore.dev>
References: <444818@nixpkgs.nixlore.dev> <444818.rc2393717082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444818#discussion_r2399272462
X-GitHub-Login: moinakb001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
> @@ -159,7 +160,10 @@ stdenv.mkDerivation (
> [...]
>          mv $out/bin/set-xcode-analyzer $python/bin
>        fi
> +
>        mv $out/share/clang/*.py $python/share/clang
> +      wrapPythonProgramsIn "$python/share/clang" "$out $pythonPath"
> +
>        rm $out/bin/c-index-test
>        patchShebangs $python/bin

>Do we know why upstream doesn't install these to bin, and instead hides them in share?

Theyre just mirroring what clang does. Clang puts them in share as a default install location.
EDIT: if you're referring to clang and not the upstream nix package, then 🤷 

>Would extending this to $python/share/clang as well be enough? I guess if it doesn't use any extra libraries we don't need wrapPythonProgramsIn.

Eh, maybe but its just a syntactic difference (same binaries) so I don't really care to change it.
