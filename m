From: "DazWorrall" <DazWorrall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] nixos/cloud-images: add configFile hooks
Date: Tue, 23 Jun 2026 16:13:02 +0000
Message-ID: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637
X-GitHub-Login: DazWorrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add `configFile` options to the Azure and Amazon EC2 image builders so callers can control the `/etc/nixos/configuration.nix` file installed into generated images.

This follows the existing pattern from [`virtualisation.googleComputeImage.configFile`](https://github.com/NixOS/nixpkgs/blob/b1ef643f07c065ba63d723fc59d7188119403881/nixos/modules/virtualisation/google-compute-image.nix#L41-L50): callers may provide a custom runtime configuration file, while the default behaviour remains unchanged.

GPT 5.5 helped generate the patch, I validated them manually by building the images with some customisation, mounting the result and checking the customisations were persisted.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534637
base-commit: b0b5526bb11051b8026b1be69620fb2f29f00739
