From: "pmoust" <pmoust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] brig: init at 0.5.0
Date: Sun, 01 Nov 2026 16:49:46 +0000
Message-ID: <581828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581828
X-GitHub-Login: pmoust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces the `brig` attribute. The previous package, sahib/brig, a file synchronisation tool on IPFS, has been unmaintained since 2023 ([upstream says so](https://github.com/sahib/brig/issues/122#issuecomment-1575540994)) and its last release is from 2020. The first commit removes it. The second adds `brig`, a CLI that runs a coding agent in a microVM sandbox and hands it one project directory and the credentials named for it. Upstream: https://github.com/brig-sh/brig, Apache-2.0, release v0.5.0.

The package builds `brig`, `brigd` (session daemon) and `brig-broker` (credential broker) from source with `buildGoModule`, installs shell completions, and checks `brig version` with `versionCheckHook`.

It does not package the runtime Brig drives. On macOS that is `hull`, a signed binary that cannot be rebuilt from source. On Linux it is containerd with the `urunc` shim built from a branch that has no release yet, plus a guest kernel. The package comment and `longDescription` say so, and `brig doctor` names what is missing. A runtime package can follow once urunc has a release.

Tests run on Linux. On darwin `doCheck` is off because the secret store tests write to the real login keychain.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [x] Package tests, including `passthru.tests` ([tests.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)) and `versionCheckHook`
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` (new package, no dependents)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] 26.11 Release Notes
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581828
base-commit: a8743d48b7dfe579ed10a20570e393bce41624e1
