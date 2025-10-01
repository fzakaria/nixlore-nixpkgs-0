From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: add python tools like clang-format-diff to clang-tools
Date: Wed, 01 Oct 2025 07:38:47 +0000
Message-ID: <444818.rc2393717082@nixpkgs.nixlore.dev>
In-Reply-To: <444818.patch.9f63884d844c@nixpkgs.nixlore.dev>
References: <444818@nixpkgs.nixlore.dev> <444818.patch.9f63884d844c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444818#discussion_r2393717082
X-GitHub-Login: alyssais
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

Would extending this to $python/share/clang as well be enough?  I guess if it doesn't use any extra libraries we don't need wrapPythonProgramsIn.
