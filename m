From: "blackdragon2447" <blackdragon2447@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dino: Call functonality breaks between latest stable and unstable
Date: Sat, 07 Mar 2026 21:38:09 +0000
Message-ID: <497706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497706
X-GitHub-Login: blackdragon2447
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `dino` package in the latest unstable does not have call functionality in the latest unstable, even though it does in latest stable and the package did not change since then.

### Steps to reproduce

Using the following flake:
```
{
  inputs = {
    # Unstable, pinned to the latest commit at the moment of testing
    nixpkgs.url = "github:nixos/nixpkgs/aca4d95fce4914b3892661bcb80b8087293536c6";
    # Lastest stable
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-25.11";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-stable,
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
      };
      pkgs-stable = import nixpkgs-stable {
        inherit system;
      };
    in
    {
      devShells.${system} = {
        works = pkgs.mkShell {
          packages = with pkgs-stable; [ dino ];
        };
        broken = pkgs.mkShell {
          packages = with pkgs; [ dino ];
        };
      };
    };
}
```
Run `nix develop .#broken`
Log in
Open a direct message conversation
Observe that there is no call button in the top right 

The `nix develop .#works` does have the call button in the top right

### Expected behaviour

Dino has call functionality

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 26.05 (Yarara), 26.05.20260223.2fc6539`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20260226-dev_0bcdfe2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/avery_the_dragon/.config/nix/nix.conf:/nix/store/85c3yc8x58nfwpxipivy0849922fhk0l-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/avery_the_dragon/.nix-profile/etc/xdg/nix/nix.conf:/home/avery_the_dragon/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/avery_the_dragon/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/avery_the_dragon/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4vphw2ng9hgr19gksws5643c4033vkxz-lix-2.95.0-pre20260226-dev_0bcdfe2/share`
 - nixpkgs: `/nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source`

### Notify maintainers

@alyssais 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497706
