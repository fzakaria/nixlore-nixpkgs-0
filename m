From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pypyPackages` & `python2Packages` cannot instantiate expressions with fixed-point arguments to `buildPython*`
Date: Mon, 05 Jan 2026 23:05:35 +0000
Message-ID: <477098.c3712398495@nixpkgs.nixlore.dev>
In-Reply-To: <477098@nixpkgs.nixlore.dev>
References: <477098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477098#issuecomment-3712398495
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually test for obvious unrecoverable evaluation failures. `pypy3Packages.beets` is a recoverable failure:

```
$ nix eval --impure --expr 'with import ./. {}; builtins.tryEval pypy3Packages.beets'
{ success = true; value = «error: mypy-1.17.1 not supported for interpreter pypy3.11»; }
```

The failure is fine: it can be caught and can be dealt with (skipped when scanning for packages).

```
$ nix eval --impure --expr 'with import ./. {}; builtins.tryEval pypy27Packages.beets'
error:
       … while calling the 'tryEval' builtin
         at «string»:1:21:
            1| with import ./. {}; builtins.tryEval pypy27Packages.beets
             |                     ^

       … while evaluating a branch condition
         at pkgs/development/interpreters/python/passthrufun.nix:43:13:
           42|             name: value:
           43|             if lib.isDerivation value then
             |             ^
           44|               lib.extendDerivation (

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at pkgs/development/python-modules/beets/default.nix:216:5:
          215|   disabledTestPaths =
          216|     beets.passthru.plugins.disabledTestPaths
             |     ^
          217|     ++ [
```

This one - not so much.
