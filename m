From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chickenPackages.chickenEggs: update
Date: Tue, 09 Sep 2025 12:35:43 +0000
Message-ID: <439007.c3270527818@nixpkgs.nixlore.dev>
In-Reply-To: <439007@nixpkgs.nixlore.dev>
References: <439007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439007#issuecomment-3270527818
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` evals still broken for me on darwin, looks like we need to merge #440201 to fix.
```
       … while querying the derivation named 'chicken-glut-1.20'

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'chicken-glut-1.20'
         whose name attribute is located at /Users/siraben/.cache/nixpkgs-review/pr-441428/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:538:13

       … while evaluating attribute 'CSC_OPTIONS' of derivation 'chicken-glut-1.20'
         at /Users/siraben/.cache/nixpkgs-review/pr-441428/nixpkgs/pkgs/development/compilers/chicken/5/overrides.nix:27:5:
           26|   addToCscOptions = opt: old: {
           27|     CSC_OPTIONS = lib.concatStringsSep " " ([ old.CSC_OPTIONS or "" ] ++ lib.toList opt);
             |     ^
           28|   };

       … while calling the 'concatStringsSep' builtin
         at /Users/siraben/.cache/nixpkgs-review/pr-441428/nixpkgs/pkgs/development/compilers/chicken/5/overrides.nix:27:19:
           26|   addToCscOptions = opt: old: {
           27|     CSC_OPTIONS = lib.concatStringsSep " " ([ old.CSC_OPTIONS or "" ] ++ lib.toList opt);
             |                   ^
           28|   };

       … while evaluating a path segment
         at /Users/siraben/.cache/nixpkgs-review/pr-441428/nixpkgs/pkgs/development/compilers/chicken/5/overrides.nix:94:10:
           93|     // (addToCscOptions [
           94|       "-I${(lib.getDev pkgs.libglut)}/include"
             |          ^
           95|       "-I${(lib.getDev pkgs.libGL)}/include"

       error: cannot coerce null to a string: null
https://github.com/NixOS/nixpkgs/pull/441428 failed to build: Failed to list packages: nix-env failed with exit code 1
```
