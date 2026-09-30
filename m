From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: mark unsupported interpreter with `meta.problems.unsupportedPython`
Date: Wed, 30 Sep 2026 08:09:10 +0000
Message-ID: <540720.c5906978430@nixpkgs.nixlore.dev>
In-Reply-To: <540720@nixpkgs.nixlore.dev>
References: <540720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540720#issuecomment-5906978430
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the effect:
```
nixpkgs_factor-lang on  python-disabled-problem [$] 
❯ nix repl
Nix 2.34.8
Type :? for help.
nix-repl> lib = import ./lib                                           

nix-repl> pkgs = import ./. { config = { allowAliases = false; checkMeta = true; }; }

nix-repl> pkgs.python315Packages.numpy_1                               
error:
       … while evaluating the attribute 'drvPath'
         at /home/shamrock/Projects/NixOS/nixpkgs_factor-lang/lib/customisation.nix:415:11:
          414|         // {
          415|           drvPath =
             |           ^
          416|             assert condition;

       … in the condition of the assert statement
         at /home/shamrock/Projects/NixOS/nixpkgs_factor-lang/lib/customisation.nix:416:13:
          415|           drvPath =
          416|             assert condition;
             |             ^
          417|             drv.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'python3.15-numpy-1.26.4' in /home/shamrock/Projects/NixOS/nixpkgs_factor-lang/pkgs/development/python-modules/numpy/1.nix:196 because it has problems:
       - unsupportedPython (kind "broken"): numpy-1.26.4 not supported for interpreter python3.15

       See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
       To allow evaluation regardless, use:
       - Nixpkgs import: import nixpkgs { config = <below code>; }
       - NixOS: nixpkgs.config = <below code>;
       - nix-* commands: Put below code in ~/.config/nixpkgs/config.nix

         {
           problems.handlers = {
             numpy.unsupportedPython = "warn"; # or "ignore"
           };
         }
```
