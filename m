From: "aarontrom" <aarontrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bottles: Refusing to evaluate package 'lsfg-vk-2.0.0'
Date: Thu, 29 Oct 2026 10:38:13 +0000
Message-ID: <580456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580456
X-GitHub-Login: aarontrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Hi, 

I got the clear error after I tried to update a system via `nix flake update` and then a `nixos-rebuild switch` that the package `lsfg-vk-2.0.0` was refued to be evaluated, because it has an unfree license (‘cc-by-nc-nd-40’). 

I figured out that this package is used in `bottles` so when I removed `bottles` from my config, the updated system was build. 

### Steps to reproduce

That should be the basic flake.nix to reproduce this error:

```
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.bottles;
    };
}
```

### Minimal reproducer

```nix

```

### Expected behaviour

Expected behaviour is to update bottle to version 67.4 as stated in [search.nixos.org](https://search.nixos.org/packages?channel=unstable&query=bottles)

### Screenshots

_No response_

### Relevant log output

```console
nix run nixpkgs#bottles
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'bottles-67.4'
         whose name attribute is located at /nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'paths' of derivation 'bottles-67.4'
         at /nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source/pkgs/build-support/trivial-builders/default.nix:615:9:
          614|         passAsFile = defaultPassAsFile;
          615|         paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |         ^
          616|         buildCommand = ''

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'lsfg-vk-2.0.0' in /nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source/pkgs/by-name/ls/lsfg-vk/package.nix:45 because it has an unfree license (‘cc-by-nc-nd-40’)
       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "lsfg-vk"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `""`
 - nixpkgs: `/nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source`


### Notify maintainers

@psydvl 
@Gliczy 
@XBagon 

---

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
GitHub: https://github.com/NixOS/nixpkgs/issues/580456
