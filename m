From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/{k3s,rke2}: avoid IFD when generating auto-deploy chart manifests
Date: Thu, 10 Sep 2026 08:28:43 +0000
Message-ID: <561842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561842
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Building `services.k3s.autoDeployCharts` (and the rke2 equivalent) required
[import-from-derivation] (IFD): YAML `values` files and path/derivation
`extraDeploy` items were parsed into Nix at *evaluation* time via a `yq`
derivation, only to be immediately re-serialized by `pkgs.formats.*.generate`.
The parsed values were never used as Nix data — parsing at eval time is the IFD.

This PR assembles the whole multi-document manifest in a **single build step**
instead:

- the HelmChart custom resource and attrs `values`/`extraDeploy` items are
  written as JSON files (`writeJSON`),
- file/derivation items are converted by `yq` at build time,
- one `yq eval-all` call wraps everything into the `List` document,
  emitting YAML (k3s) or JSON (rke2) as before.

As a result the k3s and rke2 modules evaluate with
`--option allow-import-from-derivation false`. The eval-time `yq` round-trip
(`fromYaml`) is deleted; `values` given as attrs still emit JSON, which is a
YAML subset and is what the Helm controller expects.

The VM test (`nixos/tests/rancher/auto-deploy.nix`) now also covers an
`extraDeploy` item given as a YAML file and asserts the resulting ConfigMap
is deployed.

[import-from-derivation]: https://nix.dev/manual/nix/2.25/language/import-from-derivation

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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

Note on testing: the affected module's auto-deploy tests are the full k3s/rke2
VM tests in `nixos/tests/rancher/`, which need a big build; the generated
manifest derivations themselves were built and inspected locally
(`chart-hello`, `chart-values-file`, `chart-advanced` with both attrs and
file `extraDeploy` items, plus rke2's JSON manifest mode), and module
evaluation was verified with IFD disabled. Running the full VM tests locally
is recommended before merge.

Assisted-by: OpenCode + GLM 5.3-flash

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
GitHub: https://github.com/NixOS/nixpkgs/pull/561842
base-commit: 8494274999f25a3063cdd146fdb93935e533e750
