From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: always use default LLVM version
Date: Mon, 01 Sep 2025 17:39:52 +0000
Message-ID: <439264.c3242998902@nixpkgs.nixlore.dev>
In-Reply-To: <439264@nixpkgs.nixlore.dev>
References: <439264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439264#issuecomment-3242998902
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439264`
Commit: `c4a5576f7bdd10916321d8d580881368f7fe9f85`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- haskellPackages.llvm-ffi
- haskellPackages.llvm-ffi.doc
- haskellPackages.llvm-tf

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- haskellPackages.llvm-ffi
- haskellPackages.llvm-ffi.doc
- haskellPackages.llvm-tf

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- haskellPackages.llvm-tf

  :white_check_mark: 2 packages built:

- haskellPackages.llvm-ffi
- haskellPackages.llvm-ffi.doc

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- haskellPackages.llvm-tf

  :white_check_mark: 2 packages built:

- haskellPackages.llvm-ffi
- haskellPackages.llvm-ffi.doc

---

Error logs: `x86_64-darwin`

haskellPackages.llvm-tf
<pre>    To import instances alone, use: import Control.Applicative()
   |
49 | import Control.Applicative (liftA2, pure, (<$>))
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

private/LLVM/ExecutionEngine/Marshal.hs:56:50: warning: [GHC-38856] [-Wunused-imports]
    The import of ‘Word’ from module ‘Data.Word’ is redundant
   |
56 | import Data.Word (Word8, Word16, Word32, Word64, Word)
   |                                                  ^^^^

private/LLVM/ExecutionEngine/Marshal.hs:222:54: warning: [GHC-62161] [-Wincomplete-uni-patterns]
    Pattern match(es) are non-exhaustive
    In a lambda abstraction: Patterns of type ‘[a]’ not matched: []
    |
222 |     MS.evalState $ Trav.sequence $ pure $ MS.state $ \(y:ys) -> (y,ys)
    |                                                      ^^^^^^^^^^^^^^^^^
ld: framework not found vecLib
clang: error: linker command failed with exit code 1 (use -v to see invocation)
`cc' failed in phase `Linker'. (Exit code: 1)</pre>

---

Error logs: `aarch64-darwin`

haskellPackages.llvm-tf
<pre>    To import instances alone, use: import Control.Applicative()
   |
49 | import Control.Applicative (liftA2, pure, (<$>))
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

private/LLVM/ExecutionEngine/Marshal.hs:56:50: warning: [GHC-38856] [-Wunused-imports]
    The import of ‘Word’ from module ‘Data.Word’ is redundant
   |
56 | import Data.Word (Word8, Word16, Word32, Word64, Word)
   |                                                  ^^^^

private/LLVM/ExecutionEngine/Marshal.hs:222:54: warning: [GHC-62161] [-Wincomplete-uni-patterns]
    Pattern match(es) are non-exhaustive
    In a lambda abstraction: Patterns of type ‘[a]’ not matched: []
    |
222 |     MS.evalState $ Trav.sequence $ pure $ MS.state $ \(y:ys) -> (y,ys)
    |                                                      ^^^^^^^^^^^^^^^^^
ld: framework not found vecLib
clang: error: linker command failed with exit code 1 (use -v to see invocation)
`cc' failed in phase `Linker'. (Exit code: 1)</pre>

---

`haskellPackages.llvm-tf` seems to be already broken on master for darwin, so that's not a regression.
