From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: Use final pname and version
Date: Fri, 19 Dec 2025 22:57:57 +0000
Message-ID: <471428.c3676942476@nixpkgs.nixlore.dev>
In-Reply-To: <471428@nixpkgs.nixlore.dev>
References: <471428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471428#issuecomment-3676942476
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says it caused infinite recursion on things like `coq.ocamlPackages.algaeff`:

```
$ nix build --no-link -f. coq.ocamlPackages.algaeff
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /tmp/bisect/nixpkgs/lib/customisation.nix:317:7:
          316|     if missingArgs == { } then
          317|       makeOverridable f allArgs
             |       ^
          318|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at /tmp/bisect/nixpkgs/lib/customisation.nix:182:7:
          181|       in
          182|       if isAttrs result then
             |       ^
          183|         result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at /tmp/bisect/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:84:22:
           83|       # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
           84|       args = rattrs (args // { inherit finalPackage overrideAttrs; });
             |                      ^
           85|       #              ^^^^
```
