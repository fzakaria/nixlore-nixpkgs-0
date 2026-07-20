From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: nixos/test-driver: expose as a python library
Date: Mon, 20 Jul 2026 14:36:24 +0000
Message-ID: <543820.c5023463111@nixpkgs.nixlore.dev>
In-Reply-To: <543820@nixpkgs.nixlore.dev>
References: <543820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543820#issuecomment-5023463111
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm without further patches i got this to run some time ago. it looks like this: https://github.com/applicative-systems/nixos-test-driver-manual/tree/extra-package/examples/python-package

When trying to run the devshell through:
```terminal-session
nix develop github:applicative-systems/nixos-test-driver-manual?ref=extra-package#usertest
```
I get the following error:
```terminal-session
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nix-shell'
         whose name attribute is located at «github:NixOS/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:541:11

       … while evaluating attribute 'nativeBuildInputs' of derivation 'nix-shell'
         at «github:NixOS/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:590:11:
          589|           depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          590|           nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |           ^
          591|           depsBuildTarget = elemAt (elemAt dependencies 0) 2;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'nixos-test-driver' missing
       at «github:applicative-systems/nixos-test-driver-manual/54a01f7b61c6a1643f755dc3bd7b13f927ba2cfc»/flake.nix:97:17:
           96|               (pkgs.python3.withPackages (p: [
           97|                 p.nixos-test-driver
             |                 ^
           98|               ]))

```
And the comment for the devshell says that this is the environment that is needed to get the desired functionality:

> Dev shell for hacking on examples/python-package/usertest in an
   IDE. It provides a Python interpreter that already has
   `nixos-test-driver` (and therefore `test_driver`) on its
   `sys.path`, plus ty for in-editor type checking.

But since the `nixos-test-driver` is not a python package yet I don't think this line [here](https://github.com/applicative-systems/nixos-test-driver-manual/blob/54a01f7b61c6a1643f755dc3bd7b13f927ba2cfc/flake.nix#L97) should work:
```nix
(pkgs.python3.withPackages (p: [
  p.nixos-test-driver
]))
```
But when I switch the `nixpkgs` input of:
https://github.com/applicative-systems/nixos-test-driver-manual/tree/extra-package/examples/python-package
in the following way:
```diff
diff --git a/flake.nix b/flake.nix
index 53cb7ef..3b9cb75 100644
--- a/flake.nix
+++ b/flake.nix
@@ -5,7 +5,7 @@
     flake-parts.url = "github:hercules-ci/flake-parts";
     flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
 
-    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
+    nixpkgs.url = "github:a-kenji/nixpkgs/ke-nixos-test-driver-init";
 
     mkdocs-flake.url = "github:applicative-systems/mkdocs-flake";
```
I get the following integration in my editor as soon as I drop into the devshell:

https://github.com/user-attachments/assets/df63bd2c-6b6d-4c27-8a40-8bc1a0e4fb8a
https://github.com/user-attachments/assets/5abeb141-3602-47d2-8688-67f6c8f2c6e0

and `go-to-definition` also works and correctly brings me to the correct source of the test driver that I am currently using into the `store`.

This also could have caught issues that would have been introduced through changes to the `nixos-test-driver` easier. [This](https://github.com/nix-community/disko/pull/1258/changes/8ebce63228c7fe1b622d4256dbf579ae17482054) nixpkgs bump introduced a silent! error in the test driver, which could have been caught through proper type checking.
