From: "EvilBoi123" <EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.systems: PkgsCross.msp430.buildPackage.gcc fails to build
Date: Tue, 24 Nov 2026 15:47:32 +0000
Message-ID: <592627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592627
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

whenever tries to build any package in pkgsCross.msp430.* fails with infinite recursion..

### Steps to reproduce

cancel@nixos ~ [1]> NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix build --impure nixpkgs#pkgsCross.msp430.buildPackages.gcc

### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/f9049db6bf22140acbba6eb6cff398f8c4a941b0";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnsupportedSystem = true;
        };
      };
    in
    {
      packages.${system}.default = pkgs.pkgsCross.msp430.buildPackages.gcc;
    };
}
```
### Expected behaviour

would cause failure to build for the package

### Screenshots

_No response_

### Relevant log output
```console
cancel@nixos ~> nix build ./test
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'msp430-elf-gcc-wrapper-16.2.0'
         whose name attribute is located at «github:NixOS/nixpkgs/f9049db6bf22140acbba6eb6cff398f8c4a941b0?narHash=sha256-zIMFYC2DxXiZ9cHoyFMNrvScJUcdxICmB5PVrRnk1Cc%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'bintools' of derivation 'msp430-elf-gcc-wrapper-16.2.0'

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = strict.${outputName};
             |                 ^
           51|       drvPath = strict.drvPath;
```
### Additional context

if <nixpkgs>{}; were imported with config for
crossSystem = {
    config = "msp430-elf";
    libc = null;
  };

it would compile, but standard

#include <stdio.h>

int main(){
	printf("Hello World\n");
	return 0;
}

would not compile with complains due to lack of stdio.h not being found

### System metadata

cancel@nixos ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.5, NixOS, 26.11 (Zokor), 26.11.20261123.f9049db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/n6pjl4q9r7is4vq31n2d97z4ibs31sg5-source`

### Notify maintainers

@alyssais

---
i am not sure to ping to whom, your name is the only one that comes up
**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592627
