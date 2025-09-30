From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc{948,967,984,9101,9121,9122}: fix build with gcc15
Date: Tue, 30 Sep 2025 11:51:19 +0000
Message-ID: <447396.c3351640631@nixpkgs.nixlore.dev>
In-Reply-To: <447396@nixpkgs.nixlore.dev>
References: <447396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447396#issuecomment-3351640631
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447396`
Commit: `cd23427e78baf12f20c854c4258dec98a55fd85d`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- haskell.packages.ghc96.haskell-language-server
- haskell.packages.ghc98.haskell-language-server
- hedgewars
- tamarin-prover

  :white_check_mark: 33 packages built:

- elm-land (elmPackages.elm-land)
- elmPackages.create-elm-app
- elmPackages.elm
- elmPackages.elm-format
- elmPackages.elm-pages
- elmPackages.elm.doc
- haskell.compiler.ghc9101
- haskell.compiler.ghc9101.doc
- haskell.compiler.ghc912 (haskell.compiler.ghc9122)
- haskell.compiler.ghc912.doc (haskell.compiler.ghc9122.doc)
- haskell.compiler.ghc9121
- haskell.compiler.ghc9121.doc
- haskell.compiler.ghc94 (haskell.compiler.ghc948)
- haskell.compiler.ghc94.doc (haskell.compiler.ghc948.doc)
- haskell.compiler.ghc96 (haskell.compiler.ghc967)
- haskell.compiler.ghc96.doc (haskell.compiler.ghc967.doc)
- haskell.compiler.ghc98 (haskell.compiler.ghc984)
- haskell.compiler.ghc98.doc (haskell.compiler.ghc984.doc)
- haskell.compiler.native-bignum.ghc9101
- haskell.compiler.native-bignum.ghc9101.doc
- haskell.compiler.native-bignum.ghc912 (haskell.compiler.native-bignum.ghc9122)
- haskell.compiler.native-bignum.ghc912.doc (haskell.compiler.native-bignum.ghc9122.doc)
- haskell.compiler.native-bignum.ghc9121
- haskell.compiler.native-bignum.ghc9121.doc
- haskell.compiler.native-bignum.ghc94 (haskell.compiler.native-bignum.ghc948)
- haskell.compiler.native-bignum.ghc94.doc (haskell.compiler.native-bignum.ghc948.doc)
- haskell.compiler.native-bignum.ghc96 (haskell.compiler.native-bignum.ghc967)
- haskell.compiler.native-bignum.ghc96.doc (haskell.compiler.native-bignum.ghc967.doc)
- haskell.compiler.native-bignum.ghc98 (haskell.compiler.native-bignum.ghc984)
- haskell.compiler.native-bignum.ghc98.doc (haskell.compiler.native-bignum.ghc984.doc)
- haskell.packages.ghc912.haskell-language-server
- haskell.packages.ghc94.haskell-language-server
- oama

---

Error logs: `x86_64-linux`

haskell.packages.ghc96.haskell-language-server
<pre>                                      IO [Rewrite Universe]
                  with actual type: TransformT IO [Rewrite Universe]
      NB: ‘ghc-exactprint-1.7.1.0:Language.Haskell.GHC.ExactPrint.Transform.TransformT’
            is defined in ‘Language.Haskell.GHC.ExactPrint.Transform’
                in package ‘ghc-exactprint-1.7.1.0’
          ‘TransformT’
            is defined in ‘Language.Haskell.GHC.ExactPrint.Transform’
                in package ‘ghc-exactprint-1.7.1.0’
    • In the expression:
        constructfromFunMatches imports fun_id fun_matches
      In the expression:
        let imports = mempty
        in constructfromFunMatches imports fun_id fun_matches
      In a case alternative:
          First (Just (fun_id, fun_matches))
            -&gt; let imports = mempty
               in constructfromFunMatches imports fun_id fun_matches
    |
661 |                 constructfromFunMatches imports fun_id fun_matches
    |                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^</pre>

haskell.packages.ghc98.haskell-language-server
<pre>                                      IO [Rewrite Universe]
                  with actual type: TransformT IO [Rewrite Universe]
      NB: ‘ghc-exactprint-1.8.0.0:Language.Haskell.GHC.ExactPrint.Transform.TransformT’
            is defined in ‘Language.Haskell.GHC.ExactPrint.Transform’
                in package ‘ghc-exactprint-1.8.0.0’
          ‘TransformT’
            is defined in ‘Language.Haskell.GHC.ExactPrint.Transform’
                in package ‘ghc-exactprint-1.8.0.0’
    • In the expression:
        constructfromFunMatches imports fun_id fun_matches
      In the expression:
        let imports = mempty
        in constructfromFunMatches imports fun_id fun_matches
      In a case alternative:
          First (Just (fun_id, fun_matches))
            -&gt; let imports = mempty
               in constructfromFunMatches imports fun_id fun_matches
    |
661 |                 constructfromFunMatches imports fun_id fun_matches
    |                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^</pre>

---

`hedgewars` and `tamarin-prover` have deps that fail with cmake errors.
`haskell-language-server` probably fails with something that https://github.com/NixOS/nixpkgs/pull/444937 fixed on `staging-next`
