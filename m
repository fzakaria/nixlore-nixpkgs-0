From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.beets: allow to override passthru
Date: Mon, 29 Dec 2025 13:08:33 +0000
Message-ID: <467091.c3696477674@nixpkgs.nixlore.dev>
In-Reply-To: <467091@nixpkgs.nixlore.dev>
References: <467091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467091#issuecomment-3696477674
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that this caused infinite recursion eval failure (was python version failure before):

```
$ nix-instantiate -A pypy2Packages.beets
error:
       … while evaluating a branch condition
         at pkgs/development/interpreters/python/passthrufun.nix:43:13:
           42|             name: value:
           43|             if lib.isDerivation value then
             |             ^
           44|               lib.extendDerivation (

       … while calling a functor (an attribute set with a '__functor' attribute)
         at lib/customisation.nix:334:7:
          333|     if missingArgs == { } then
          334|       makeOverridable f allArgs
             |       ^
          335|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at pkgs/development/python-modules/beets/default.nix:216:5:
          215|   disabledTestPaths =
          216|     beets.passthru.plugins.disabledTestPaths
             |     ^
          217|     ++ [
```
