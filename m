From: "Indra55" <Indra55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bezel: init at 1.0.0
Date: Sat, 10 Oct 2026 19:20:29 +0000
Message-ID: <572577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572577
X-GitHub-Login: Indra55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Bezel v1.0.0, a Linux daemon for configurable trackpad edge gestures, with the upstream author listed as its package maintainer.

Builds the tagged release from source, supplies explicit shell and notification executable paths, installs the example configuration, and provides a nix-update script.

Upstream: https://github.com/Indra55/bezel
Release: https://github.com/Indra55/bezel/releases/tag/v1.0.0

Related: https://github.com/NixOS/nixpkgs/pull/534821, an existing package and NixOS module proposal currently packaging v0.1.8. This submission adds the v1.0.0 package against current master. It does not add a NixOS module.

Validation: `nix-build -A bezel` passed on x86_64-linux inside the official Nix 2.35.2 Docker image, with Nix sandboxing disabled. The build ran all 17 upstream Rust tests successfully. The packaged executable prints `bezel v1.0.0`, and the example configuration is installed. Nixpkgs' maintainer validation and nixpkgs-vet both passed. The new package enables structured attributes as required by nixpkgs-vet.

Physical trackpad behavior, aarch64 building, and nixpkgs-review have not been verified for this submission. Configured gesture commands and the optional swayosd backend need their executables available in the runtime environment.

AI assistance: Codex (GPT-6)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572577
base-commit: 258aeefe8b4d8a37d0d4e553939a8421dc1c97e7
