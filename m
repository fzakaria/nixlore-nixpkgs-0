From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pypyPackages` & `python2Packages` cannot instantiate expressions with fixed-point arguments to `buildPython*`
Date: Mon, 05 Jan 2026 10:19:30 +0000
Message-ID: <477098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477098
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #271387 and #476965 merged, try to run:

```sh
nix-instantiate --show-trace -A pypy2Packages.inject
```

And get:

```nix
error:
       … while evaluating a branch condition
         at /home/doron/repos/nixpkgs/pkgs/development/interpreters/python/passthrufun.nix:43:13:
           42|             name: value:
           43|             if lib.isDerivation value then
             |             ^
           44|               lib.extendDerivation (

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/doron/repos/nixpkgs/lib/customisation.nix:334:7:
          333|     if missingArgs == { } then
          334|       makeOverridable f allArgs
             |       ^
          335|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found a function: «lambda @ /home/doron/repos/nixpkgs/pkgs/development/python-modules/inject/default.nix:11:21»
```

cc @trofi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477098
