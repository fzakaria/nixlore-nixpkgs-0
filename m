From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyprlandPlugins.hy3: Will not load on unstable because it has not been built against 0.52.x of Hyprland
Date: Fri, 14 Nov 2025 20:31:44 +0000
Message-ID: <461697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461697
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

If you upgrade hy3 and hyprland to the unstable branch, you will find that hy3 fails to load. The errors you get point to hy3 not having been built against 0.52.x of Hyprland. I have tried addressing this myself by building hy3 with flake, namely the flake:

```nix
# flake.nix

{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  # use the github shorthand with the tag; this resolves Git refs more reliably
  hyprland.url = "github:hyprwm/Hyprland/v0.52.1?submodules=1";
    # where 0.52.1 is the hyprland release version
    # or "github:hyprwm/Hyprland?submodules=1" to follow the development branch

    hy3 = {
      url = "github:outfoxxed/hy3/hl0.51.0"; # where {version} is the hyprland release version
      # or "github:outfoxxed/hy3" to follow the development branch.
      # (you may encounter issues if you dont do the same for hyprland)
      inputs.hyprland.follows = "hyprland";
    };
  };

  outputs = { nixpkgs, home-manager, hyprland, hy3, ... }: {
    # expose the hy3 package from the hy3 input so it can be built directly
    packages.x86_64-linux.hy3 = hy3.packages.x86_64-linux.hy3;

    # also set the defaultPackage for this system to hy3 for convenience
    defaultPackage.x86_64-linux = hy3.packages.x86_64-linux.hy3;

    homeConfigurations."fusion809@nixos" = home-manager.lib.homeManagerConfiguration {
      pkgs = nixpkgs.legacyPackages.x86_64-linux;

      modules = [
        hyprland.homeManagerModules.default

        {
          wayland.windowManager.hyprland = {
            enable = true;
            plugins = [ hy3.packages.x86_64-linux.hy3 ];
          };
        }
      ];
    };
  };
}
```

But pointing to my flake's libhy3.so file in hyprland.conf leads to the same errors. But I am sure if this package is rebuilt against 0.52.x, I can load it and this error will go away. 

### Steps to reproduce

Install, such as in your system configuration, hy3 and hyprland from nixos-unstable. Add:

```
plugin = /run/current-system/sw/lib/libhy3.so
```

to your hyprland.conf and you will find that all hy3: commands in your hyprland.conf give errors as hy3 is undefined. 

### Expected behaviour

For hy3 to load when running Hyprland 0.52.1 from the unstable branch with the aforementioned plugin line. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.05 (Warbler), 25.05.812778.3acb677ea67d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/7gqdrfgabgxvibhdc0lrznlxqcpsb1yx-nixos-25.05/nixos`

### Notify maintainers

@aacebedo @johnrtitor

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461697
