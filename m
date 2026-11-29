From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/make-disk-image, *-image: use buildPackages for image-building tools
Date: Sun, 29 Nov 2026 16:49:51 +0000
Message-ID: <595117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595117
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/lib/make-disk-image.nix` runs image-building tools on `buildPlatform`, so taking them from target `pkgs` (and `config.system.build.nixos-install`) broke cross-compiled nixos configurations (e.g. `x86_64-linux` -> `x86_64-unknown-linux-musl` with `virtualisation.useBootLoader = true` or `disk-image.nix`).

- `nixos/lib/make-disk-image.nix`:
  - Switch build-time tools, default `OVMF`, `closureInfo`, `channelSources` (still using `pkgs.path`), `runCommand`, `vmTools.runInLinuxVM`, and `nixos-install` to `pkgs.buildPackages`.
  - Add eval-time assertions for:
    - `buildPlatform.isLinux` (for `lkl` and `vmTools`),
    - `buildPlatform.canExecute hostPlatform` when `installBootLoader` is enabled or `contents` sets `user`/`group` (`nixos-enter` runs target binaries),
    - matching CPU architectures across `buildPlatform`, `hostPlatform`, and `OVMF` when `touchEFIVars` is enabled.
- `nixos/modules/virtualisation/{azure,digital-ocean,google-compute,hyperv,linode,proxmox,virtualbox,vmware}-image.nix`: switch `postVM` tools (and Proxmox's `cfgFile` builder) to `pkgs.buildPackages`.
```mermaid
---
title: make-disk-image.nix Cross-Compilation Platform Boundaries (drawn by Gemini 4 Neon)
---
flowchart TD
    G1{{"Eval assert: buildPlatform.isLinux<br/>(lkl & vmTools require Linux)"}}:::guard
    IN["hostPlatform inputs (data only, never executed)<br/>toplevel closure · pkgs.path · additionalPaths"]:::hostData

    subgraph S1["Stage 1: preVM — runs on buildPlatform"]
        P1["pkgs.buildPackages tools<br/>closureInfo · nix · nixos-install (was config.system.build.*)<br/>parted · sgdisk · mkfs.ext4 · lkl"]:::build
    end

    G1 --> P1
    IN -. "copied as data" .-> P1

    subgraph S2["Stage 2: buildPackages.vmTools.runInLinuxVM — buildPlatform kernel"]
        P2["Base VM ops (pkgs.buildPackages)<br/>util-linux · e2fsprogs · dosfstools · nixos-enter"]:::build

        subgraph OPT["Optional cross-boundary hooks (may combine)"]
            direction LR
            subgraph X1["canExecute cross (e.g. x86_64-gnu → musl)"]
                G2{{"Eval assert: buildPlatform.canExecute hostPlatform"}}:::guard
                TB["Executes hostPlatform binaries via nixos-enter<br/>switch-to-configuration boot / chown"]:::hostExec
                G2 --> TB
            end
            subgraph X2["Same-CPU UEFI (e.g. x86_64-gnu → musl)"]
                G3{{"Eval assert: build == host == OVMF CPU"}}:::guard
                TC["UEFI NVRAM (preVM + QEMU pflash)<br/>buildPackages.OVMF.fd → efi-vars.fd"]:::bridge
                G3 --> TC
            end
        end

        P2 -. "if installBootLoader<br/>or contents user/group" .-> G2
        P2 -. "if touchEFIVars" .-> G3
    end

    subgraph S3["Stage 3: postVM — runs on buildPlatform"]
        P3["pkgs.buildPackages converters<br/>qemu-img + 8 *-image.nix postVM tools"]:::build
    end

    P1 -- "onlyNixStore = false" --> P2
    P1 -- "onlyNixStore = true (skips VM)<br/>✓ any cross arch, e.g. x86_64 → aarch64" --> P3
    P2 -- "no target exec<br/>✓ any cross arch, e.g. x86_64 → aarch64" --> P3
    TB --> P3
    TC --> P3

    classDef build fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    classDef hostData fill:#dcfce7,stroke:#16a34a,stroke-dasharray:4 2,color:#14532d
    classDef hostExec fill:#ffedd5,stroke:#ea580c,color:#7c2d12
    classDef bridge fill:#fef3c7,stroke:#d97706,color:#78350f
    classDef guard fill:#fee2e2,stroke:#dc2626,stroke-width:2px,stroke-dasharray:5 5,color:#7f1d1d
```
| Scenario | `buildPlatform` -> `hostPlatform` | Result |
|---|---|---|
| Native Linux (incl. `virtualisation.host.pkgs`) | `x86_64 -> x86_64`, `aarch64 -> aarch64` | Unchanged (`.drvPath` identical) |
| Cross with `canExecute` (e.g. `musl64`, `i686` non-EFI) | `x86_64-gnu -> x86_64-musl` | Builds with native `buildPackages` |
| Cross without `canExecute`, no target exec (`onlyNixStore` or `!installBootLoader` without `user`/`group`/`touchEFIVars`) | `x86_64 -> aarch64` | Builds with native `buildPackages` |
| Cross without `canExecute` + `installBootLoader` / `user`/`group` / `touchEFIVars` | `x86_64 -> aarch64` | Assertion failure |
| Non-Linux `buildPlatform` | `aarch64-darwin -> aarch64-linux` | Assertion failure |

Reproducible test harness (Written by Gemini 4 Neon)
Run negative assertions:
```sh
nix-instantiate --eval --strict test-make-disk-image.nix -A assertions
```
Build individual test groups (e.g. native / cross):
```sh
nix-build test-make-disk-image.nix -A native -A crossCanExecute -A crossNoExecute
```
```nix
{
  nixpkgs ? ./.,
  buildSystem ? builtins.currentSystem,
}:

let
  sameArchCrossSystem =
    if buildSystem == "aarch64-linux" then
      "aarch64-unknown-linux-musl"
    else
      "x86_64-unknown-linux-musl";

  crossArchSystem = if buildSystem == "aarch64-linux" then "x86_64-linux" else "aarch64-linux";

  evalNixos =
    {
      hostSystem,
      modules ? [ ],
    }:
    import (nixpkgs + "/nixos/lib/eval-config.nix") {
      system = null;
      modules = [
        (nixpkgs + "/nixos/modules/profiles/minimal.nix")
        (
          { config, ... }:
          {
            nixpkgs.buildPlatform = buildSystem;
            nixpkgs.hostPlatform = hostSystem;
            system.stateVersion = config.system.nixos.release;
          }
        )
      ]
      ++ modules;
    };

  bareRootFs = {
    fileSystems."/" = {
      device = "/dev/vda1";
      fsType = "ext4";
    };
  };

  makeDiskImage =
    nixos: args:
    import (nixpkgs + "/nixos/lib/make-disk-image.nix") (
      {
        inherit (nixos) pkgs config;
        lib = nixos.pkgs.lib;
      }
      // args
    );

  nativeEfi = evalNixos {
    hostSystem = buildSystem;
    modules = [
      bareRootFs
      {
        boot.loader.systemd-boot.enable = true;
        boot.loader.efi.canTouchEfiVariables = true;
      }
    ];
  };

  crossCanExec = evalNixos {
    hostSystem = sameArchCrossSystem;
    modules = [
      bareRootFs
      {
        boot.loader.systemd-boot.enable = true;
        boot.loader.efi.canTouchEfiVariables = true;
      }
    ];
  };

  crossNoExec = evalNixos {
    hostSystem = crossArchSystem;
    modules = [
      bareRootFs
      {
        boot.loader.grub.enable = false;
      }
    ];
  };

  mkCloudImage =
    moduleName: hostSystem: extraModules:
    (evalNixos {
      inherit hostSystem;
      modules = [
        (nixpkgs + "/nixos/modules/virtualisation/${moduleName}.nix")
      ]
      ++ extraModules;
    }).config.system.build.image;

  cloudModules = {
    azure = "azure-image";
    digitalOcean = "digital-ocean-image";
    googleCompute = "google-compute-image";
    hyperv = "hyperv-image";
    linode = "linode-image";
    proxmox = "proxmox-image";
    virtualbox = "virtualbox-image";
    vmware = "vmware-image";
  };

in
{
  # 1. Native regression checks
  native = {
    diskImage =
      (evalNixos {
        hostSystem = buildSystem;
        modules = [
          (nixpkgs + "/nixos/modules/virtualisation/disk-image.nix")
        ];
      }).config.system.build.image;

    efiAndContents = makeDiskImage nativeEfi {
      partitionTableType = "efi";
      installBootLoader = true;
      touchEFIVars = true;
      format = "qcow2";
      contents = [
        {
          source = builtins.toFile "hello.txt" "hello";
          target = "/etc/hello.txt";
          user = "root";
          group = "root";
          mode = "0644";
        }
      ];
    };

    onlyNixStore = makeDiskImage nativeEfi {
      onlyNixStore = true;
      installBootLoader = false;
      format = "raw";
    };
  };

  # 2. Same-arch cross compilation (canExecute = true)
  crossCanExecute = {
    efiFull = makeDiskImage crossCanExec {
      partitionTableType = "efi";
      installBootLoader = true;
      touchEFIVars = true;
      format = "qcow2";
      contents = [
        {
          source = builtins.toFile "cross.txt" "cross-ok";
          target = "/etc/cross.txt";
          user = "root";
          group = "root";
        }
      ];
    };

    diskImage =
      (evalNixos {
        hostSystem = sameArchCrossSystem;
        modules = [
          (nixpkgs + "/nixos/modules/virtualisation/disk-image.nix")
        ];
      }).config.system.build.image;
  };

  # 3. Cross-arch compilation (canExecute = false, no target binary execution)
  crossNoExecute = {
    onlyNixStore = makeDiskImage crossNoExec {
      onlyNixStore = true;
      installBootLoader = false;
      format = "qcow2";
    };

    noBootLoaderVm = makeDiskImage crossNoExec {
      partitionTableType = "legacy";
      installBootLoader = false;
      touchEFIVars = false;
      format = "raw";
      contents = [
        {
          source = builtins.toFile "data.txt" "data-only";
          target = "/etc/data.txt";
          mode = "0644";
        }
      ];
    };
  };

  # 4. Cloud / VM image modules
  cloudImagesNative = builtins.mapAttrs (_: m: mkCloudImage m buildSystem [ ]) cloudModules;
  cloudImagesCross = builtins.mapAttrs (_: m: mkCloudImage m sameArchCrossSystem [ ]) cloudModules;

  # 5. Negative eval assertion tests (all should evaluate to true)
  assertions =
    let
      darwinBuild = import (nixpkgs + "/nixos/lib/eval-config.nix") {
        system = null;
        modules = [
          (nixpkgs + "/nixos/modules/profiles/minimal.nix")
          bareRootFs
          (
            { config, ... }:
            {
              nixpkgs.buildPlatform = "aarch64-darwin";
              nixpkgs.hostPlatform = "aarch64-linux";
              system.stateVersion = config.system.nixos.release;
            }
          )
        ];
      };
      expectFail = expr: !(builtins.tryEval expr).success;
    in
    {
      rejectNonLinuxBuild = expectFail (
        (makeDiskImage darwinBuild {
          installBootLoader = false;
        }).drvPath
      );

      rejectCrossInstallBootLoader = expectFail (
        (makeDiskImage crossNoExec {
          installBootLoader = true;
        }).drvPath
      );

      rejectCrossContentsUserGroup = expectFail (
        (makeDiskImage crossNoExec {
          installBootLoader = false;
          contents = [
            {
              source = builtins.toFile "x" "x";
              target = "/etc/x";
              user = "root";
              group = "root";
            }
          ];
        }).drvPath
      );

      # Explicitly set partitionTableType = "efi" to hit the new arch assertion
      rejectCrossTouchEFIVars = expectFail (
        (makeDiskImage crossNoExec {
          partitionTableType = "efi";
          installBootLoader = false;
          touchEFIVars = true;
        }).drvPath
      );

      rejectMismatchedOvmf = expectFail (
        (makeDiskImage nativeEfi {
          partitionTableType = "efi";
          touchEFIVars = true;
          OVMF = crossNoExec.pkgs.OVMF.fd;
        }).drvPath
      );
    };
}
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595117
base-commit: 21adeff4f2273b31756f9d1023a01596402ca955
