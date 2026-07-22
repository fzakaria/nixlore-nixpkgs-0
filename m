From: "k3a" <k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openboardview: 9.95.2 -> 10.0.0
Date: Wed, 22 Jul 2026 14:56:27 +0000
Message-ID: <539727.c5047754734@nixpkgs.nixlore.dev>
In-Reply-To: <539727@nixpkgs.nixlore.dev>
References: <539727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539727#issuecomment-5047754734
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds and works fine for me with Nix on Arch Linux and jinja2 is necessary during build, otherwise this will happen:
```
Running phase: buildPhase
build flags: -j32 SHELL=/nix/store/c9mv5v53f7vy3wd00ah0f77k509mzmn7-bash-5.3p15/bin/bash
[  1%] glad_gl-generate
Cleaning /build/source/build/src/gladsources/glad_gl
[  2%] Building C object src/CMakeFiles/mpc.dir/mpc/mpc.c.o
[  4%] Building C object src/sqlite3/CMakeFiles/SQLite3.dir/sqlite3.c.o
Generating with args --out-path /build/source/build/src/gladsources/glad_gl --api gl:compatibility=3.2 --extensions   --reproducible c
Traceback (most recent call last):
  File "<frozen runpy>", line 203, in _run_module_as_main
  File "<frozen runpy>", line 88, in _run_code
  File "/build/source/src/glad/glad/__main__.py", line 18, in <module>
    from glad.generator import GenerationInfo
  File "/build/source/src/glad/glad/generator/__init__.py", line 7, in <module>
    from jinja2 import Environment, ChoiceLoader, PackageLoader
ModuleNotFoundError: No module named 'jinja2'
```
