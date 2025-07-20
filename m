From: "Drew-Daniels" <Drew-Daniels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: simplex-chat-desktop
Date: Sun, 20 Jul 2025 13:08:49 +0000
Message-ID: <426923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426923
X-GitHub-Login: Drew-Daniels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- Create a `flake.nix` file that looks something like this:

```nix
{
  description = "NixOS Configuration Flake";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    programsdb.url = "github:wamserma/flake-programs-sqlite";
    programsdb.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    ...
  } @ inputs: {
    nixosConfigurations = {
      nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {
          inherit inputs;
        };
        modules = [
          ./configuration.nix
          ./hardware-configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.users.drew = import ./home.nix;
          }
        ];
      };
    };
  };
}
```
- Create a `home.nix` file that looks something like this:

```nix
{
  config,
  pkgs,
  ...
}: {
  home.username = "drew";
  home.homeDirectory = "/home/drew";
  home.stateVersion = "24.11"; # Please read the comment before changing.
  nixpkgs.config.allowUnfree = true;

  home.packages = with pkgs; [
    simplex-chat-desktop
  ];

  home.file = {
  };

  home.sessionVariables = {
  };

  programs.home-manager = {
    enable = true;
  };
}
```

- Update inputs using: `nix flake update --flake flake.nix`
- Build using the latest inputs with: `sudo nixos-rebuild switch --flake flake.nix`
- See you get a build error when installing `simplex-chat-desktop` because the hashes don't match

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/303204832

### Relevant log output

```console
building the system configuration...
error: hash mismatch in fixed-output derivation '/nix/store/phd4zz5pq9x9f73rv6cga9x5hwpav75s-simplex-desktop-x86_64.AppImage.drv':
         specified: sha256-QTq2hBuFfuCvQ9EDcSW5M7bpkBvhYjYXCkKaRqLyblg=
            got:    sha256-DxOq0pimXxvXDi65Hryp7Fv++M6a+V1qYyDSSEgttQs=
error: 1 dependencies of derivation '/nix/store/ivzzxka8m7r2svnqlv8iq94jmz96ih01-simplex-chat-desktop-6.4.0-extracted.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3kgprcyrv8qlyl25ql1v94q09v45yzp3-simplex-chat-desktop-6.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/px7x90drl8rb0v0d8pdpp3fad4rf0dgi-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5k1hsigrxghgwiz43f4fmdlcvfd0q7q1-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m9ksrw3c6jh5m1f42aw5wnky5qvwjxsv-unit-home-manager-drew.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3xq7b2659yw62bnkl1is7r34s25zngfm-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ydbxgdqq1c79pn93b2nybc5r1pj3z8y9-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/37xwbl2zx6p6295xwdkf4apjn7jmf62j-nixos-system-nixos-25.11.20250719.c87b95e.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/drew/.config/nixos#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

```bash
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.36, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/426923
