From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Darwin linux-builder drop-in solution with Rosetta support
Date: Tue, 21 Jul 2026 11:33:48 +0000
Message-ID: <544193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces a Linux builder for macOS that makes `x86_64-linux` builds ~2.5× faster by running the NixOS guest on Apple's native Virtualization.framework with Rosetta. It also has a smaller closure than the qemu build by offloading a lot to the apple framework.

This is designed as a ~one-line drop-in swap for `darwin.linux-builder`.

The PR consists of:

- `pkgs.vzvm`, an Apple Virtualization.framework based VMM. It is minimized for the projected use case as a linux-builder drop-in replacement with Rosetta support. Forwards ssh TCP connects via vsock to get around the NAT setup from outside.
- split up the linux-builder NixOS module to a qemu-agnostic part
- Add the vzvm-specific linux-builder module next to the qemu-specific one
- made sure that the qemu-vm module split did NOT change the qemu-vm derivation hash that we have right now.

The following nix-darwin configuration snippet can be used to run it:
```nix
{ pkgs, ... }:
{
  nix.linux-builder = {
    enable = true;

    package = pkgs.darwin.linux-builder-vz; # new
    systems = [
      "aarch64-linux"
      "x86_64-linux" # new
    ];

    ephemeral = true; # wipe the data disk on every start
    maxJobs = 4;
    supportedFeatures = [
      "kvm" # requires nestedVirtualization below (OPTIONAL)
      "benchmark"
      "big-parallel"
      "nixos-test"
    ];

    config = {
      virtualisation = {
        darwin-builder = {
          diskSize = 40 * 1024; # MiB
          memorySize = 8 * 1024; # MiB
        };
        cores = 8;

        # OPTIONAL:
        # Real /dev/kvm in the guest, for running NixOS VM tests on the
        # builder. Needs macOS 15+ and an M3 or newer chip.
        vz.nestedVirtualization = true; # new
      };
    };
  };
}
```
Regarding the AI policy: The upstream project has been developed with some LLM help but human-maintained and 110% human-reviewed and tested. All code in *this PR* is hand-written, but i let an LLM correct my sometimes bad english (not a native speaker).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/544193
base-commit: 459f9e2c0c47a474df1d6f6cbf4c183b11d1aaa2
