From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.torch:_ensure_torch_compile_can?= =?utf-8?q?_find_and_use_gcc_from=E2=80=A6?=
Date: Thu, 25 Sep 2025 23:46:44 +0000
Message-ID: <446105.rc2380543302@nixpkgs.nixlore.dev>
In-Reply-To: <446105.patch.e32b31c7ef95@nixpkgs.nixlore.dev>
References: <446105@nixpkgs.nixlore.dev> <446105.patch.e32b31c7ef95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446105#discussion_r2380543302
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -365,6 +365,12 @@ buildPythonPackage rec {
>      substituteInPlace torch/csrc/profiler/unwind/unwind.cpp \
>        --replace-fail 'addr2line_binary_ = "addr2line"' 'addr2line_binary_ = "${lib.getExe' binutils "addr2line"}"'
>    ''
> +  # Ensures torch compile can find and use compilers from nix.
> +  + ''
> +    substituteInPlace torch/_inductor/config.py \
> +      --replace-fail '"clang++" if sys.platform == "darwin" else "g++"' \
> +      '"${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}c++"}"'

- We really need to come up with a consistent policy on whether we early-bind compiler paths in python modules...
- More like `targetPackages.stdenv.cc`, otherwise it'll be the cross-compiler executable for the Build platform (or is this mean to be run at build-time?)
