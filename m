From: "rbpdt" <rbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.torch:_ensure_torch_compile_can?= =?utf-8?q?_find_and_use_gcc_from=E2=80=A6?=
Date: Fri, 26 Sep 2025 00:10:16 +0000
Message-ID: <446105.rc2380567355@nixpkgs.nixlore.dev>
In-Reply-To: <446105.rc2380543302@nixpkgs.nixlore.dev>
References: <446105@nixpkgs.nixlore.dev> <446105.rc2380543302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446105#discussion_r2380567355
X-GitHub-Login: rbpdt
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

This is for runtime, good catch, will fix
