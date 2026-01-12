From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Mon, 12 Jan 2026 11:08:16 +0000
Message-ID: <477208.rc2681798498@nixpkgs.nixlore.dev>
In-Reply-To: <477208.rc2676315707@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.rc2676315707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2681798498
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -418,6 +418,7 @@ lib.extendMkDerivation {
>            optional-dependencies
>            ;
>          updateScript = nix-update-script { };
> +        ${if attrs.stdenv or null != null then "__stdenvPythonCompat" else null} = attrs.stdenv;

I see it!

Interestingly, it causes a stack overflow (uncaught) instead of an infinite recursion (caught).

```nix
nix-repl> pkgs.python3Packages.callPackage ({ lib, clangStdenv, buildPythonPackage, emptyDirectory }: buildPythonPackage (finalAttrs: { name = "python-package-stub"; src = emptyDirectory; pyproject = true; stdenv = clangStdenv; })) { }
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/shamrock/Projects/NixOS/nixpkgs/lib/customisation.nix:334:7:
          333|     if missingArgs == { } then
          334|       makeOverridable f allArgs
             |       ^
          335|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at /home/shamrock/Projects/NixOS/nixpkgs/lib/customisation.nix:199:7:
          198|       in
          199|       if isAttrs result then
             |       ^
          200|         result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: stack overflow; max-call-depth exceeded
       at /home/shamrock/Projects/NixOS/nixpkgs/lib/lists.nix:1954:23:
         1953|   */
         1954|   intersectLists = e: filter (x: elem x e);
             |                       ^
         1955|

```
