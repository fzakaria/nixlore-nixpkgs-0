From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: autotools-language-server
Date: Wed, 16 Jul 2025 14:02:50 +0000
Message-ID: <425798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425798
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

add `autotools-language-server` to config and rebuild

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/301765252

### Relevant log output

```console
… while evaluating derivation 'autotools-language-server-0.0.22'
         whose name attribute is located at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'autotools-language-server-0.0.22'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:544:13:
          543|             depsHostHostPropagated = elemAt (elemAt propagatedDependencies 1) 0;
          544|             propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
             |             ^
          545|             depsTargetTargetPropagated = elemAt (elemAt propagatedDependencies 2) 0;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/customisation.nix:400:13:
          399|               drv.${outputName}.drvPath;
          400|             outPath =
             |             ^
          401|               assert condition;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/customisation.nix:400:13:
          399|               drv.${outputName}.drvPath;
          400|             outPath =
             |             ^
          401|               assert condition;

       … in the condition of the assert statement
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/customisation.nix:401:15:
          400|             outPath =
          401|               assert condition;
             |               ^
          402|               drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/check-meta.nix:653:9:
          652|         # or, alternatively, just output a warning message.
          653|         handled = (
             |         ^
          654|           if valid == "yes" then

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/check-meta.nix:657:14:
          656|           else if valid == "no" then
          657|             (handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; })
             |              ^
          658|           else if valid == "warn" then

       … while calling 'handleEvalIssue'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/check-meta.nix:301:5:
          300|     { meta, attrs }:
          301|     {
             |     ^
          302|       reason,

       … while calling the 'throw' builtin
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/check-meta.nix:318:5:
          317|     in
          318|     handler msg;
             |     ^
          319|

       error: Package ‘python3.13-lsp-tree-sitter-0.0.17’ in /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/development/python-modules/lsp-tree-sitter/default.nix:44 is marked as broken, refusing to evaluate.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.5, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@doronbehar 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425798
