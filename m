From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 22 Sep 2025 15:31:18 +0000
Message-ID: <441728.rc2369028094@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2368592211@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2368592211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2369028094
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -78,13 +100,51 @@ buildPythonPackage rec {
> [...]
> +          ];
> +        }
> +        # Triton JIT requires a C compiler at runtime and imports files from the test directory.
> +        ''
> +          import os, sys, runpy
> +
> +          os.environ["CC"] = "${stdenv.cc}/bin/gcc"
> +          os.environ["CXX"] = "${stdenv.cc}/bin/g++"

Yes, so

- `lib` has a helper function to take a package `p`'s `bin` output (if exists) and construct the `.../bin/${exe}` path: `lib.getExe' drv exe` or just `lib.getExe drv` if same as `pname` (`meta.mainProgram`)
- in the setting where multiple platforms are involved (say your local laptop, and a target riscv board), `pkgs.foobar` refers to the derivation you can build on the current machine, and it'll produce outputs for your target ("Host"), and there's extra work that you do if you need a different variant of it;
- `stdenv` and `stdenv.cc` are special, they will give you outputs for your local machine (because you use `cc` build time), not for your target
