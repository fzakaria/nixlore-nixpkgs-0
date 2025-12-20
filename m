From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocamlPackages.buildDunePackage: infinite recursion for some ocaml 4.13 packages
Date: Sat, 20 Dec 2025 09:28:31 +0000
Message-ID: <472645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472645
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Prior to commit fd520c28c5b84d85c716d0c93d7e8d7e36cc9833 packages like
```
ocaml-ng.ocamlPackages_4_13.cohttp-async
ocaml-ng.ocamlPackages_4_13.caqti-async
```
Threw an assertion error:
```
error: cohttp-async-5.3.1 is not available for OCaml 4.13.1
```
Now there is an infinite recursion.

### Steps to reproduce

```
nix build github:nixos/nixpkgs/fd520c28c5b84d85c716d0c93d7e8d7e36cc9833#ocaml-ng.ocamlPackages_4_13.cohttp-async
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at «github:nixos/nixpkgs/fd520c28c5b84d85c716d0c93d7e8d7e36cc9833»/lib/customisation.nix:317:7:
          316|     if missingArgs == { } then
          317|       makeOverridable f allArgs
             |       ^
          318|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/fd520c28c5b84d85c716d0c93d7e8d7e36cc9833»/lib/customisation.nix:182:7:
          181|       in
          182|       if isAttrs result then
             |       ^
          183|         result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at «github:nixos/nixpkgs/fd520c28c5b84d85c716d0c93d7e8d7e36cc9833»/pkgs/stdenv/generic/make-derivation.nix:84:22:
           83|       # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
           84|       args = rattrs (args // { inherit finalPackage overrideAttrs; });
             |                      ^
           85|       #              ^^^^
```
Previous behavior:
```
nix build github:nixos/nixpkgs/e16453a1a96760a65be9a3e68a7c5f91472441e6#ocaml-ng.ocamlPackages_4_13.cohttp-async
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at «github:nixos/nixpkgs/e16453a1a96760a65be9a3e68a7c5f91472441e6»/lib/customisation.nix:317:7:
          316|     if missingArgs == { } then
          317|       makeOverridable f allArgs
             |       ^
          318|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/e16453a1a96760a65be9a3e68a7c5f91472441e6»/lib/customisation.nix:182:7:
          181|       in
          182|       if isAttrs result then
             |       ^
          183|         result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cohttp-async-5.3.1 is not available for OCaml 4.13.1
```

### Expected behaviour

An assertion error: cohttp-async-5.3.1 is not available for OCaml 4.13.1

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 26.05 (Yarara), 26.05.20251218.c6245e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/24b29jfv23y9mh5ib7a5yljcgm0n65kw-source`

### Notify maintainers

@ulrikstrid @vbgl 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/472645
