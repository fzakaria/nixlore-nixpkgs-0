From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellModules.darcs: drop unused fgl
Date: Sat, 25 Jul 2026 06:18:13 +0000
Message-ID: <543351.c5077280060@nixpkgs.nixlore.dev>
In-Reply-To: <543351@nixpkgs.nixlore.dev>
References: <543351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543351#issuecomment-5077280060
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I tried a few different cross builds:
- `pkgsStatic.haskellPackages.darcs` fails for different reasons in the darcs build itself.
- `pkgsCross.aarch64-multiplatform.haskellPackages.darcs` fails to build `fgl` with:
  ```
  Data/Graph/Inductive/Monad.hs:23:1: error: [GHC-87897]
      • Exception when trying to run compile-time code:
          External interpreter terminated (-15)
      • In the annotation:
          {-# ANN module "HLint: ignore Redundant lambda" #-}
     |
  23 | {-# ANN module "HLint: ignore Redundant lambda" #-}
     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  ```
  and

  ```
  Data/Graph/Inductive/Query/Dominators.hs:24:1: error: [GHC-87897]
      • Exception when trying to run compile-time code:
          getBin: Not a valid Unicode code point!
      • In the annotation: {-# ANN iDom "HLint: ignore Use ***" #-}
     |
  24 | {-# ANN iDom "HLint: ignore Use ***" #-}
     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  
  Data/Graph/Inductive/Query/Dominators.hs:24:1: error: [GHC-24922]
      • ‘ghc-prim.’ is not in scope at a reify
      • In the annotation: {-# ANN iDom "HLint: ignore Use ***" #-}
     |
    24 | {-# ANN iDom "HLint: ignore Use ***" #-}
     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  ```
- `pkgsCross.musl64.haskellPackages.darcs` fails to build `fgl` with:
  ```
  <no location info>: error:
      panic! (the 'impossible' happened)
    GHC version 9.10.3:
          mallocStrings:spliceLit
    CallStack (from HasCallStack):
      panic, called at compiler/GHC/ByteCode/Asm.hs:148:12 in ghc-9.10.3-de89:GHC.ByteCode.Asm
  
  
  Please report this as a GHC bug:  https://www.haskell.org/ghc/reportabug
  ```
The cross build to musl64 indeed works afterwards, the one to aarch64 still fails with `dist/build/darcs/darcs: runProcess: posix_spawnp: invalid argument (Exec format error)` in the darcs build itself.

Overall this does not look like "TemplateHaskell and its cross-compilation failures".
