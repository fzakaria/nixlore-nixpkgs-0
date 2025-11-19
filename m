From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: soundsource: hash mismatch in fixed-output derivation
Date: Wed, 19 Nov 2025 05:29:17 +0000
Message-ID: <463091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463091
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am observing the following error during build of `soundsource`: 

```
error: hash mismatch in fixed-output derivation '/nix/store/szjzfqvlf0681lnagns96p8pvxbdsv01-SoundSource.zip.drv':
         specified: sha256-qjX+po4wOS2VzHfxSsVTysrFiP+ngoliler4RSM4dk8=
            got:    sha256-/de2JbaqymAv0hS6eW1NjcTpCJF1oXeprUu7/oSH/YI=
```

### Steps to reproduce

## Setup

```
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    inputs@{
      self,
      nix-darwin,
      nixpkgs,
      ...
    }:
    let
      specialArgs = { inherit inputs; };
    in
    rec {
      darwinConfigurations."f" = nix-darwin.lib.darwinSystem {
        system = "aarch64-darwin";
        inherit specialArgs;
        modules = [
          ./configuration.nix
        ];
      };
    };
}
```

```
# configuration.nix

{
  inputs,
  pkgs,
  ...
}:
{
  environment = {
    systemPackages = [
      pkgs.soundsource
    ];
  };
}
```

## Commands

```shell
nix flake update
darwin-rebuild build --flake .#f
```

### Expected behaviour

should not observe `hash mismatch in fixed-output derivation` during build

### Screenshots

_No response_

### Relevant log output

```console
building the system configuration...
warning: Git tree '/Users/darren/.config/nix' is dirty
error: hash mismatch in fixed-output derivation '/nix/store/szjzfqvlf0681lnagns96p8pvxbdsv01-SoundSource.zip.drv':
         specified: sha256-qjX+po4wOS2VzHfxSsVTysrFiP+ngoliler4RSM4dk8=
            got:    sha256-/de2JbaqymAv0hS6eW1NjcTpCJF1oXeprUu7/oSH/YI=
error: 1 dependencies of derivation '/nix/store/r10s69ahaikc677hk8w5iiclv3wxk03d-soundsource-5.8.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/chjha54jdx2838v1cmc5389pssvdic5f-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d2b30daklhxzgymr0gciqzfcii888gv5-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yszrq27cw6iggwymymwdzgw05776p1sv-darwin-system-25.11.3bda9f6.drv' failed to build
```

### Additional context

_No response_

### System metadata

warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/pgrkqlci4gld1kp0qdhjzp1zazxblj2b-stdenv-darwin
copying path '/nix/store/pgrkqlci4gld1kp0qdhjzp1zazxblj2b-stdenv-darwin' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/ybmnblw90230yl4p0l18ghwx9ry597bz-source`

### Notify maintainers

@emilytrau @FlameFlag 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/463091
