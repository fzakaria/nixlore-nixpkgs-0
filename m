From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux-7.3-modules
Date: Fri, 23 Oct 2026 19:18:01 +0000
Message-ID: <578000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578000
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```bash
flake update
NIXPKGS_ALLOW_UNFREE=1 nixos-rebuild switch --impure --flake .#name
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/4d47nb0xjm9q3wap5xf7ga4aymm1xhbd-linux-7.3-modules.drv'.
       Reason: builder failed with exit code 25.
       Output paths:
         /nix/store/rfvzvmh2blgjvd3sjfrsj87qdy3fbwlj-linux-7.3-modules
       Last 6 log lines:
       > structuredAttrs is enabled
       > pkgs.buildEnv error: two given paths contain a conflicting subpath:
       >   `/nix/store/apvrr7vdmp7ac07a9rm3spjq9mp2ln3i-v4l2loopback-0.15.4/lib/modules/7.3.0/modules.symbols.bin' and
       >   `/nix/store/45qn2fl65npgnlmhcgzaps9hspgxbdq7-linux-7.3-modules/lib/modules/7.3.0/modules.symbols.bin'
       > hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
       > hint: `pkgs.nix-diff` can be used to compare derivations
       For full logs, run:
         nix log /nix/store/4d47nb0xjm9q3wap5xf7ga4aymm1xhbd-linux-7.3-modules.drv
```
### Additional context

`nix log /nix/store/xim63paffn2qgi6pqs2id5f8s5rv768f-linux-7.3-modules.drv` does not provide additional info

Is somewhat similar to;

- #576406 however I'm **not** using `v4l2loopback` directly
- #551845 however I'm **not** using `minikube` directly

`flake.lock` snippets
```json
{
  "nodes": {
    "home-manager": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1792773325,
        "narHash": "sha256-bvba9Lts8r8d15MdIDMwJGDxLtJiTlasKtAZyhTDzXk=",
        "owner": "nix-community",
        "repo": "home-manager",
        "rev": "6d9655f76459099b0db2f57b13563729c7022aa7",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "repo": "home-manager",
        "type": "github"
      }
    },

    "nixos-hardware": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1792697326,
        "narHash": "sha256-2UBK0jdmPANGaeAIoVOZY+hSPB2Gy13ZuZeSxP3vF8k=",
        "owner": "NixOS",
        "repo": "nixos-hardware",
        "rev": "1b418b8f203e49a92f250f8babdd19af1b6f7a7f",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "master",
        "repo": "nixos-hardware",
        "type": "github"
      }
    },

    "nixpkgs": {
      "locked": {
        "lastModified": 1792502884,
        "narHash": "sha256-IoNisKcGbUjdd45qCqywGMCYmZ5EnkxezvLII0FWwNA=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "02c087f3fe673c9e317f206a627cb6b910336dbe",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },

    "nur": {
      "inputs": {
        "flake-parts": "flake-parts",
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1792774363,
        "narHash": "sha256-kyOuJkdZXJLSXzLKUUcqSu9W6/3TVIZOmakeA6D29KQ=",
        "owner": "nix-community",
        "repo": "NUR",
        "rev": "d15d0f0ab6c2913151daa0e6c4a6830a860fd0bc",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "repo": "NUR",
        "type": "github"
      }
    },

    "root": {
      "inputs": {
        "home-manager": "home-manager",
        "nixos-hardware": "nixos-hardware",
        "nixpkgs": "nixpkgs",
        "nur": "nur",
        "sops-nix": "sops-nix"
      }
    },

    "sops-nix": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1792655475,
        "narHash": "sha256-4ChDjNgJM5uKwTuecLHxGlafAtoyKo5a7ip23J5IG3M=",
        "owner": "Mic92",
        "repo": "sops-nix",
        "rev": "e80b8b733d8452a751a25d0063abc9683b6c8185",
        "type": "github"
      },
      "original": {
        "owner": "Mic92",
        "repo": "sops-nix",
        "type": "github"
      }
    }
  }
}
```
`flake.nix` portions related to `"name"`-ed host that is popping errors
````nix
{
  description = "System wide flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    home-manager = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/home-manager";
    };

    nixos-hardware = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:NixOS/nixos-hardware/master";
    };

    sops-nix = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:Mic92/sops-nix";
    };

    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    /*...*/
  };

  outputs =
    {
      self,
      home-manager,
      nixos-hardware,
      nixpkgs,
      sops-nix,
      nur,
      ...
    }@inputs:
    {
      nixosConfigurations.name =
        let
          nixosSystemAttrs = import ./flake/nixosSystem/dell.nix inputs;
        in
        nixpkgs.lib.nixosSystem (
          nixosSystemAttrs
          // {
            modules = nixosSystemAttrs.modules ++ [
              { networking.hostName = "name"; }
              ./flake/modules/hardware/drive-name.nix
            ];
          }
        );

      /*...*/

      ##
      devShells.x86_64-linux =
        let
          pkgs = (import <nixpkgs> { }).pkgs;
        in
        {
          /**
            ## Example usage

            ```bash
            nix develop --impure .#rebuild-and-switch.name
            ```
          */
          rebuild-and-switch.name = pkgs.mkShell {
            shellHook = ''
              NIXPKGS_ALLOW_UNFREE=1 nixos-rebuild switch --impure --flake .#name;
              exit;
            '';
          };

          /*...*/
        };

      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;
    };
}
````

`./flake/nixosSystem/dell.nix` and `./flake/modules/hardware/drive-name.nix` snippets related to `boot`, `nix`, `nixpkgs`, `hardware`, and `system` configurations;
```nix
{
  pkgs,
  lib,
  config,
}:

{
  modules [
    ## Defaults for most systems
    {
      system.stateVersion = "26.05";

      nixpkgs.config.allowUnfree = true;

      boot.kernelPackages = pkgs.linuxPackages_latest;

      hardware = {
        enableRedistributableFirmware = true;
        enableAllFirmware = true;
      };

      nix.settings = {
        download-buffer-size = 524288000;
        keep-outputs = true;
        keep-derivations = true;

        experimental-features = [
          "nix-command"
            "flakes"
            "pipe-operators"
        ];
      };
    }

    ## NVIDIA -- 580
    {
      nixpkgs.config.cudaSupport = true;

      hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_580;

      boot.extraModulePackages = [
        config.boot.kernelPackages.nvidiaPackages.legacy_580
      ];

      nix.settings = {
        substituters = [
          "https://cache.nixos-cuda.org"
        ];

        trusted-public-keys = [
          "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
        ];
      };
    }

    ## x86 -- Generic
    {
      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

      ## Cross compiling stuff
      boot.binfmt.emulatedSystems = [
        "aarch64-linux"
      ];
      nix.settings.extra-platforms = [
        "aarch64-linux"
        "arm-linux"
      ];
    }

    ## x86 Dell
    {
      hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

      boot = {
        loader = {
          systemd-boot.enable = true;
          efi.canTouchEfiVariables = true;
        };

        kernelParams = [
          "fsck.mode=force"
          "fsck.repair=preen"
          "intel_iommu=on"
          "iommu=pt"
        ];

        initrd = {
          availableKernelModules = [
            "xhci_pci"
            "ahci"
            "sd_mod"
            "rtsx_pci_sdmmc"
            "virtio_pci"
            "virtio_scsi"
            "usb_storage"
            "sr_mod"
          ];

          kernelModules = [
            "vfio"
            "vfio_pci"
            "vfio_iommu_type1"
          ];
        };
      };
    }
  ];
}
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578000
