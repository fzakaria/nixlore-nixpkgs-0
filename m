From: "octoclonius" <octoclonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pihole-ftl: services.pihole-ftl.piholePackage attribute not used by pihole-ftl-setup-script.nix
Date: Sat, 06 Sep 2025 18:08:32 +0000
Message-ID: <440728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440728
X-GitHub-Login: octoclonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The pihole-ftl service allows the user to specify a custom package and piholePackage. The setup script is coded to always use pkgs.pihole however, not cfg.piholePackage, so if cfg.piholePackage is set to something other than pkgs.pihole (default), you will get an error:

```
error: attribute 'pihole' missing at /nix/store/hash-source/nixos/modules/services/networking/pihole-ftl-setup-script.nix:9:12:
    8| let
    9| pihole = pkgs.pihole;
     |               ^
   10| makePayload =
Did you mean pahole?
```

I am primarily using nixpkgs stable (25.05), but since pihole is not available on stable, I am using unstable for it. If I define an overlay for pihole, it works fine, however I should also be able to pass pihole from unstable to piholePackage in services.pihole-ftl.

### Steps to reproduce

1. I mainly use stable channel but need unstable for pihole stuff, so I have a flake.nix like:

    ```nix
    {
      inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-25.05";
        nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
      };

      outputs = {
        nixpkgs,
        nixpkgs-unstable,
        ...
      } @ inputs:
        let
          hostname = "hostname";
          stateVersion = "25.05";
          system = "aarch64-linux"; # This issue isn't system-specific to my knowledge, so change to whatever you want.
          username = "username";
        in {
          nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
            modules = [
              ./configuration.nix
            ];
    
            specialArgs = {
              inherit hostname inputs stateVersion username;
            };
    
            system = system;
          };
        };
    }
    ```

    And configuration.nix:

    ```nix
    {
      config,
      hostname,
      inputs,
      lib,
      pkgs,
      stateVersion,
      username,
      ...
    }:

    let
      piholeModules = [
        "services/networking/pihole-ftl.nix"
        "services/web-apps/pihole-web.nix"
      ];
    in
    {
      disabledModules = piholeModules;

      # Had to disable documentation ever since I added pihole from unstable channel
      documentation.nixos = {
        enable = false;
      };

      imports = [
        ./hardware-configuration.nix
      ] ++ (
        map (path: "${inputs.nixpkgs-unstable}/nixos/modules/${path}") piholeModules
      );

      nix.settings = {
        experimental-features = [
          "flakes"
          "nix-command"
        ];
      };

      services = {
        pihole-ftl = {
          enable = true;
          package = inputs.nixpkgs-unstable.legacyPackages.${pkgs.system}.pihole-ftl;
          piholePackage = inputs.nixpkgs-unstable.legacyPackages.${pkgs.system}.pihole;
        };

        pihole-web = {
          enable = config.services.pihole-ftl.enable;
          package = inputs.nixpkgs-unstable.legacyPackages.${pkgs.system}.pihole-web;
          ports = [
            80
          ];
        };
      };

      system.stateVersion = stateVersion;

      users.users.${username} = {
        isNormalUser = true;
        extraGroups = [
          "wheel"
        ];
      };
    }
    ```

1. And then I just run `sudo nixos-rebuild --flake /etc/nixos#hostname` and I get the error saying pihole attribute not found, because it's looking in stable nixpkgs instead of unstable (what I passed to piholePackage).

### Expected behaviour

Build should succeed, but it fails.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The solution is to just update `nixos/modules/services/networking/pihole-ftl-setup-script.nix`:

Change from

```nix
let
  pihole = pkgs.pihole;
```

to

```nix
let
  pihole = cfg.piholePackage;
```

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.05 (Warbler), 25.05.20250904.fe83bbd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/7xjjbj14r58g4k9iihcrb9r6j6ib9mi2-source`

### Notify maintainers

@averyvigolo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440728
