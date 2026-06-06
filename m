From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nspawn-container: add `virtualisation.writableStore`
Date: Sat, 06 Jun 2026 07:32:21 +0000
Message-ID: <528685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528685
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an option `virtualisation.writableStore` to the nspawn test driver mirroring the QEMU driver's [existing option](https://search.nixos.org/options?query=virtualisation.writableStore#show=option%253Avirtualisation.writableStore).

By default the container shares the host `/nix/store` read-only, which is efficient but prevents pushing new paths into a running container (e.g. via `nix-copy-closure --to` during a deployment). Add an opt-in `virtualisation.writableStore` that, when enabled, stages a per-container writable store: the launcher bind-mounts each top-level host store entry into a writable backing directory as a real path, then binds that over `/nix/store`. New paths land alongside the bind-mounts in the writable backing.

A writable overlayfs (as `qemu-vm.nix` uses) is not viable here: the kernel rejects an overlay upper inside the nested user namespaces of the Nix build sandbox where these containers run. Real bind-mounts are used rather than `cp -al` (cross-device against the sandbox's separate store bind mount) or a symlink farm (`nix-daemon` rejects symlinked top-level store entries).

The option defaults to `false`, preserving the existing read-only bind.

Disclaimer: I used a coding agent in the creation of this patch.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
      - `nix-build -A nixosTests.nixos-test-driver.nspawn-writable-store`
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528685
base-commit: e99d6ca7e9bc1f8fdc33b3e44c452afd988ecb8c
