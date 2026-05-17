From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell.compiler.ghc{96,98,=E2=80=A6}:_drop_obs?= =?utf-8?q?olete_workaround_on_darwin?=
Date: Sun, 17 May 2026 10:40:39 +0000
Message-ID: <520191.c4470324570@nixpkgs.nixlore.dev>
In-Reply-To: <520191@nixpkgs.nixlore.dev>
References: <520191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520191#issuecomment-4470324570
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still building the other versions, but 9.8.4 on aarch64-darwin failed with:

```
/---------------------------------------------------------\
| Successfully built program 'hp2ps' (Stage1).            |
| Executable: _build/stage1/bin/hp2ps                     |
| Program synopsis: Heap Profile to PostScript converter. |
\---------------------------------------------------------/
| Run Ghc FindHsDependencies Stage1: libraries/ghc-prim/GHC/CString.hs (and 12 more) => _build/stage1/libraries/ghc-prim/.dependencies.mk
| Remove file _build/stage1/libraries/ghc-prim/.dependencies.mk.bak
| Run Ghc CompileHs Stage1: libraries/ghc-prim/GHC/Types.hs => _build/stage1/libraries/ghc-prim/build/GHC/Types.p_o
| Remove file _build/stage1/compiler/.dependencies.mk.bak
| Run Ghc CompileHs Stage1: compiler/GHC/Utils/Containers/Internal/StrictPair.hs => _build/stage1/compiler/build/GHC/Utils/Containers/Internal/StrictPair.o
Command line: _build/stage0/bin/ghc -Wall -Wcompat -dynamic-too -hisuf hi -osuf o -hcsuf hc -static -hide-all-packages -no-user-package-db '-package-env -' '-p>
===> Command failed with error code: 1
Failed to load interface for ‘GHC.Tuple.Prim’.
There are files missing in the ‘ghc-prim-0.11.0’ package,
try running 'ghc-pkg check'.
Use -v to see a list of the files searched for.
Command failed
Build failed.
```
