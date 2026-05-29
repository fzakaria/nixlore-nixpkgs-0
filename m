From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Fri, 29 May 2026 20:50:11 +0000
Message-ID: <525702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Fleet Orbit and Fleet Desktop packages, plus a NixOS module for enrolling Orbit with a Fleet server. This was based on earlier attempts I made with a flake and using the .deb and future forks that built it from source

https://github.com/AdrielVelazquez/fleet-nixos
https://github.com/adamcik/fleet-nixos

Fleet Orbit is Fleet's lightweight osquery manager:
https://github.com/fleetdm/fleet/tree/main/orbit

Fleet Desktop is just a simple tray icon that links to the results:
https://fleetdm.com/docs/using-fleet/fleet-desktop

The Orbit package is built from source and patched for NixOS assumptions:
  - use nixpkgs-provided `osqueryd` and `fleet-desktop` paths instead of Orbit-managed downloaded components
  - place osquery logs under `/var/log/orbit`
  - support NixOS script interpreter paths under `/run/current-system/sw/bin`
  - keep Fleet script execution compatible with NixOS shebang validation

The new `services.orbit` module configures enrollment using a secret file path. Companies tend to hardcode this in the generated debian, but it's passed into the envs for this service. 

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525702
base-commit: 1e2f85c1ae13c861a69485095d9608c2b0a0cabf
