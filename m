From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 20 Nov 2026 23:07:01 +0000
Message-ID: <547171.c7052814430@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#issuecomment-7052814430
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for secret sharing. I'm curious what the ideal solution would look like to you.

One practical example from NixOS that involves multiple machines is the zerotier vpn.
I used flake.nix files because i assumed a lot of people use that for their machines, but the examples would also translate almost identical to non-flake users.

## The Machines

- jon:  controller
- sara: moon, peer
- bob:  peer

Topoloy see: https://docs.zerotier.com/protocol/#peerdiscovery
but the example should also make it clear

  Example
Ignore the python scripts (`zerotier-tools`) they are used to derive the identity-secrets, network-id, and ips, because they are derived from each other statically in a zerotier vpn.

## The idea: split consumer and producer

`flake.nix`
```
# PROTOTYPE
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = inputs: {
    backends.store.age = import ./backend-age.nix;

    # producers.<key>
    # almost equivalent to a vars.generator;
    # How resources come into existence. And nothing more.
    producers = {
      # Secret key of the machine. The first 10 hex characters are the node id.
      zerotier-identity-jon = {
        files.identity-secret = { };
        generate =
          { pkgs, ... }:
          pkgs.writeShellScript "gen-zerotier-identity-jon" ''
            export PATH="${
              pkgs.lib.makeBinPath [
                pkgs.zerotierone
                (pkgs.callPackage ./zerotier/pkgs/zerotier-tools { })
              ]
            }"
            zerotier-generate --mode identity-only --identity-secret "$out/identity-secret"
          '';
      };

      zerotier-identity-sara = {
        files.identity-secret = { };
        generate =
          { pkgs, ... }:
          pkgs.writeShellScript "gen-zerotier-identity-sara" ''
            export PATH="${
              pkgs.lib.makeBinPath [
                pkgs.zerotierone
                (pkgs.callPackage ./zerotier/pkgs/zerotier-tools { })
              ]
            }"
            zerotier-generate --mode identity-only --identity-secret "$out/identity-secret"
          '';
      };

      zerotier-identity-bob = {
        files.identity-secret = { };
        generate =
          { pkgs, ... }:
          pkgs.writeShellScript "gen-zerotier-identity-bob" ''
            export PATH="${
              pkgs.lib.makeBinPath [
                pkgs.zerotierone
                (pkgs.callPackage ./zerotier/pkgs/zerotier-tools { })
              ]
            }"
            zerotier-generate --mode identity-only --identity-secret "$out/identity-secret"
          '';
      };

      # The network id comes from the identity of the controller.
      # It is the node id of the controller + 6 random hex characters.
      zerotier-network = {
        dependencies = [ "zerotier-identity-jon" ];
        resources.network-id = { };
        generate =
          { pkgs, ... }:
          pkgs.writeShellScript "gen-zerotier-network" ''
            export PATH="${pkgs.lib.makeBinPath [ (pkgs.callPackage ./zerotier/pkgs/zerotier-tools { }) ]}"
            zerotier-generate --mode network-id \
              --identity-secret-file "$in/zerotier-identity-jon/identity-secret" \
              --network-id "$out/network-id"
          '';
      };

      # IPv6 address of the machine in the network.
      # It is fd + network id + 9993 + node id.
      zerotier-ip-jon = {
        dependencies = [
          "zerotier-identity-jon"
          "zerotier-network"
        ];
        resources.ip = { };
        generate =
          { pkgs, ... }:
          pkgs.writeShellScript "gen-zerotier-ip-jon" ''
            export PATH="${pkgs.lib.makeBinPath [ (pkgs.callPackage ./zerotier/pkgs/zerotier-tools { }) ]}"
            zerotier-generate --mode compute-ip \
              --identity-secret "$in/zerotier-identity-jon/identity-secret" \
              --network-id-file "$in/zerotier-network/network-id" \
              --ip "$out/ip"
          '';
      };

      zerotier-ip-sara = {
        dependencies = [
          "zerotier-identity-sara"
          "zerotier-network"
        ];
        resources.ip = { };
        generate =
          { pkgs, ... }:
          pkgs.writeShellScript "gen-zerotier-ip-sara" ''
            export PATH="${pkgs.lib.makeBinPath [ (pkgs.callPackage ./zerotier/pkgs/zerotier-tools { }) ]}"
            zerotier-generate --mode compute-ip \
              --identity-secret "$in/zerotier-identity-sara/identity-secret" \
              --network-id-file "$in/zerotier-network/network-id" \
              --ip "$out/ip"
          '';
      };

      zerotier-ip-bob = {
        dependencies = [
          "zerotier-identity-bob"
          "zerotier-network"
        ];
        resources.ip = { };
        generate =
          { pkgs, ... }:
          pkgs.writeShellScript "gen-zerotier-ip-bob" ''
            export PATH="${pkgs.lib.makeBinPath [ (pkgs.callPackage ./zerotier/pkgs/zerotier-tools { }) ]}"
            zerotier-generate --mode compute-ip \
              --identity-secret "$in/zerotier-identity-bob/identity-secret" \
              --network-id-file "$in/zerotier-network/network-id" \
              --ip "$out/ip"
          '';
      };
    };

    # nixosModules

    # jon is the controller. It allows every machine, so it reads the ip of each machine.
    nixosModules.jon = {
      imports = [
        ./vars-module.nix
        ./zerotier/module.nix
      ];
      # The age public key of the machine. Needed to encrypt the vars for the machine.
      vars.recipient = "age1hz24lnp6904aa4uj2k4fpq7lyvha3ap3xcd4e6lf499vrppcjv5qt23mrj";
      zerotier = {
        machine = "jon";
        controller = "jon";
        moons = [ "sara" ];
        members = [
          "jon"
          "sara"
          "bob"
        ];
      };
      vars.consumers = {
        "zerotier-identity-jon/identity-secret" = {
          path = "/run/vars/zerotier-identity-jon.identity-secret";
          user = "root";
          group = "root";
          mode = "0400";
          restartUnits = [ "zerotierone.service" ];
        };
        "zerotier-network/network-id" = {
          path = "/run/vars/zerotier-network.network-id";
          user = "root";
          group = "root";
          mode = "0444";
        };
        "zerotier-ip-jon/ip" = {
          path = "/run/vars/zerotier-ip-jon.ip";
          user = "root";
          group = "root";
          mode = "0444";
        };
        "zerotier-ip-sara/ip" = {
          path = "/run/vars/zerotier-ip-sara.ip";
          user = "root";
          group = "root";
          mode = "0444";
        };
        "zerotier-ip-bob/ip" = {
          path = "/run/vars/zerotier-ip-bob.ip";
          user = "root";
          group = "root";
          mode = "0444";
        };
      };
    };

    # sara is a moon and a peer.
    # Every machine orbits the moons, so sara reads her own ip.
    nixosModules.sara = {
      imports = [
        ./vars-module.nix
        ./zerotier/module.nix
      ];
      vars.recipient = "age14lsmwfnj63vy78wd44dwsq9ag23rcwjmt4udrzxrtyvzd69qd52sehg3e9";
      zerotier = {
        machine = "sara";
        controller = "jon";
        moons = [ "sara" ];
      };
      vars.consumers = {
        "zerotier-identity-sara/identity-secret" = {
          path = "/run/vars/zerotier-identity-sara.identity-secret";
          user = "root";
          group = "root";
          mode = "0400";
          restartUnits = [ "zerotierone.service" ];
        };
        "zerotier-network/network-id" = {
          path = "/run/vars/zerotier-network.network-id";
          user = "root";
          group = "root";
          mode = "0444";
        };
        "zerotier-ip-sara/ip" = {
          path = "/run/vars/zerotier-ip-sara.ip";
          user = "root";
          group = "root";
          mode = "0444";
        };
      };
    };

    # bob is a peer. He reads the network id and the ip of the moon sara.
    nixosModules.bob = {
      imports = [
        ./vars-module.nix
        ./zerotier/module.nix
      ];
      vars.recipient = "age1yhaakcexpklzwxu6h75flhkcxxh7cft7g85levurgps8xjvnf4nsfmz96f";
      zerotier = {
        machine = "bob";
        controller = "jon";
        moons = [ "sara" ];
      };
      vars.consumers = {
        "zerotier-identity-bob/identity-secret" = {
          path = "/run/vars/zerotier-identity-bob.identity-secret";
          user = "root";
          group = "root";
          mode = "0400";
          restartUnits = [ "zerotierone.service" ];
        };
        "zerotier-network/network-id" = {
          path = "/run/vars/zerotier-network.network-id";
          user = "root";
          group = "root";
          mode = "0444";
        };
        "zerotier-ip-sara/ip" = {
          path = "/run/vars/zerotier-ip-sara.ip";
          user = "root";
          group = "root";
          mode = "0444";
        };
      };
    };

    # nixosConfigurations.<machine>.config.vars.consumers is what the CLI reads.
    nixosConfigurations.jon = inputs.nixpkgs.lib.nixosSystem {
      modules = [
        inputs.self.nixosModules.jon
        { nixpkgs.hostPlatform = "x86_64-linux"; }
      ];
    };
    nixosConfigurations.sara = inputs.nixpkgs.lib.nixosSystem {
      modules = [
        inputs.self.nixosModules.sara
        { nixpkgs.hostPlatform = "x86_64-linux"; }
      ];
    };
    nixosConfigurations.bob = inputs.nixpkgs.lib.nixosSystem {
      modules = [
        inputs.self.nixosModules.bob
        { nixpkgs.hostPlatform = "x86_64-linux"; }
      ];
    };
  };
}
```
## The same example with this PRs design

`flake.nix`
```
# PROTOTYPE.
{
  # The head of the PR on 2026-11-20.
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/2c0d9c6e51466153b03df79380bdb78f205c026d";

  outputs =
    inputs:
    let
      zerotier-tools = pkgs: pkgs.callPackage ../prototype/zerotier/pkgs/zerotier-tools { };

      # Each machine below takes what it needs.
      secrets = {
        zerotier-identity-jon = {
          files.identity-secret = { };
          generate =
            { pkgs, ... }:
            pkgs.writeShellScript "gen-zerotier-identity-jon" ''
              export PATH="${
                pkgs.lib.makeBinPath [
                  pkgs.zerotierone
                  (zerotier-tools pkgs)
                ]
              }"
              zerotier-generate --mode identity-only --identity-secret "$out/identity-secret"
            '';
        };

        zerotier-identity-sara = {
          files.identity-secret = { };
          generate =
            { pkgs, ... }:
            pkgs.writeShellScript "gen-zerotier-identity-sara" ''
              export PATH="${
                pkgs.lib.makeBinPath [
                  pkgs.zerotierone
                  (zerotier-tools pkgs)
                ]
              }"
              zerotier-generate --mode identity-only --identity-secret "$out/identity-secret"
            '';
        };

        zerotier-identity-bob = {
          files.identity-secret = { };
          generate =
            { pkgs, ... }:
            pkgs.writeShellScript "gen-zerotier-identity-bob" ''
              export PATH="${
                pkgs.lib.makeBinPath [
                  pkgs.zerotierone
                  (zerotier-tools pkgs)
                ]
              }"
              zerotier-generate --mode identity-only --identity-secret "$out/identity-secret"
            '';
        };

        zerotier-network = {
          dependencies = [ "zerotier-identity-jon" ];
          files.network-id = { };
          generate =
            { pkgs, ... }:
            pkgs.writeShellScript "gen-zerotier-network" ''
              export PATH="${pkgs.lib.makeBinPath [ (zerotier-tools pkgs) ]}"
              zerotier-generate --mode network-id \
                --identity-secret-file "$in/zerotier-identity-jon/identity-secret" \
                --network-id "$out/network-id"
            '';
        };

        zerotier-ip-jon = {
          dependencies = [
            "zerotier-identity-jon"
            "zerotier-network"
          ];
          files.ip = { };
          generate =
            { pkgs, ... }:
            pkgs.writeShellScript "gen-zerotier-ip-jon" ''
              export PATH="${pkgs.lib.makeBinPath [ (zerotier-tools pkgs) ]}"
              zerotier-generate --mode compute-ip \
                --identity-secret "$in/zerotier-identity-jon/identity-secret" \
                --network-id-file "$in/zerotier-network/network-id" \
                --ip "$out/ip"
            '';
        };

        zerotier-ip-sara = {
          dependencies = [
            "zerotier-identity-sara"
            "zerotier-network"
          ];
          files.ip = { };
          generate =
            { pkgs, ... }:
            pkgs.writeShellScript "gen-zerotier-ip-sara" ''
              export PATH="${pkgs.lib.makeBinPath [ (zerotier-tools pkgs) ]}"
              zerotier-generate --mode compute-ip \
                --identity-secret "$in/zerotier-identity-sara/identity-secret" \
                --network-id-file "$in/zerotier-network/network-id" \
                --ip "$out/ip"
            '';
        };

        zerotier-ip-bob = {
          dependencies = [
            "zerotier-identity-bob"
            "zerotier-network"
          ];
          files.ip = { };
          generate =
            { pkgs, ... }:
            pkgs.writeShellScript "gen-zerotier-ip-bob" ''
              export PATH="${pkgs.lib.makeBinPath [ (zerotier-tools pkgs) ]}"
              zerotier-generate --mode compute-ip \
                --identity-secret "$in/zerotier-identity-bob/identity-secret" \
                --network-id-file "$in/zerotier-network/network-id" \
                --ip "$out/ip"
            '';
        };
      };

      # Settings that all machines share: the module and the age backend of this PR.
      common =
        { modulesPath, ... }:
        {
          imports = [
            "${modulesPath}/security/secrets"
            "${modulesPath}/security/secrets/example/common/backend-age.nix"
          ];
          nixpkgs.hostPlatform = "x86_64-linux";

          secrets.backends.defaults.store = "age";
          # Hack to share the vars. One directory for all machines.
          # - Garbage collection would then delete vars of other machines too.
          # - Machines vars can disagree, because two machines define the same generator
          # - files can collide
          secrets.settings.store.age.hostDirectory = "secrets";
          # test key
          secrets.settings.store.age.publicKeys = [
            "age1yn6kmuc6n6yz99ls90hk3pkfm64pk4rp3zcvhcv0v48wmhhda4ys4ee4sw"
          ];
          secrets.settings.store.age.identity.host = "${../prototype/zerotier/tests/keys/admin.txt}";
        };
    in
    {
      packages.x86_64-linux.nixos-secrets = inputs.nixpkgs.legacyPackages.x86_64-linux.nixos-secrets;

      # jon is the controller. It reads the ip of each machine.
      # So it needs to re-declare all 7 secrets. It must take care not deploy the identity of sara or bob.
      # If a user forgets 'deploy: false' they leak the private key
      nixosConfigurations.jon = inputs.nixpkgs.lib.nixosSystem {
        modules = [
          common
          {
            secrets.store = {
              zerotier-identity-jon = secrets.zerotier-identity-jon;
              zerotier-network = secrets.zerotier-network;
              zerotier-ip-jon = secrets.zerotier-ip-jon;
              zerotier-ip-sara = secrets.zerotier-ip-sara;
              zerotier-ip-bob = secrets.zerotier-ip-bob;
              # Only as dependencies of the ips.
              zerotier-identity-sara = secrets.zerotier-identity-sara // {
                files.identity-secret.deploy = false;
              };
              zerotier-identity-bob = secrets.zerotier-identity-bob // {
                files.identity-secret.deploy = false;
              };
            };
          }
        ];
      };

      # sara is a moon and a peer. She reads the network id and her own ip.
      nixosConfigurations.sara = inputs.nixpkgs.lib.nixosSystem {
        modules = [
          common
          {
            secrets.store = {
              zerotier-identity-sara = secrets.zerotier-identity-sara;
              zerotier-network = secrets.zerotier-network;
              zerotier-ip-sara = secrets.zerotier-ip-sara;
              # Only as a dependency of the network id.
              zerotier-identity-jon = secrets.zerotier-identity-jon // {
                files.identity-secret.deploy = false;
              };
            };
          }
        ];
      };

      # bob is a peer. He reads the network id and the ip of the moon sara.
      nixosConfigurations.bob = inputs.nixpkgs.lib.nixosSystem {
        modules = [
          common
          {
            secrets.store = {
              zerotier-identity-bob = secrets.zerotier-identity-bob;
              zerotier-network = secrets.zerotier-network;
              zerotier-ip-sara = secrets.zerotier-ip-sara;
              # Only as dependencies of the network id and of the ip of sara.
              zerotier-identity-jon = secrets.zerotier-identity-jon // {
                files.identity-secret.deploy = false;
              };
              zerotier-identity-sara = secrets.zerotier-identity-sara // {
                files.identity-secret.deploy = false;
              };
            };
          }
        ];
      };
    };
}
```
