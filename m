From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Fri, 23 Jan 2026 19:29:32 +0000
Message-ID: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or-tools: fix python installation in sandbox
    
  - add --no-index, --no-deps, and --no-build-isolation to pip install to
    prevent network access and environment isolation in the nix sandbox
  - move BUILD_EXAMPLES and BUILD_SAMPLES to cmakeFlags to avoid
    redundant configuration in installPhase
  - add runHook preInstall/postInstall to installPhase
  - clean up bin output by disabling sample builds at the source

This fixes the librelane build which depends on this via openroad.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/483150
base-commit: 82606b68059e5bc67ebe45679d5a2ded0e2ef8bf
