From: "Hobr" <Hobr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] harbor: init at 0.20.0
Date: Sun, 26 Jul 2026 09:31:26 +0000
Message-ID: <545885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545885
X-GitHub-Login: Hobr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Harbor](https://github.com/harbor-framework/harbor) is a framework for specifying sandboxed agent tasks for evaluation and optimization.

This PR introduces the following packages:

- `harbor` and `python3Packages.harbor`: the standalone Harbor CLI and its importable Python package.
- [`harbor-rewardkit`](https://github.com/harbor-framework/harbor/tree/main/packages/rewardkit) and `python3Packages.harbor-rewardkit`: the standalone RewardKit CLI and its importable Python library for defining and running verifiers.
- [`python3Packages.harbor-atif2otel`](https://github.com/harbor-framework/harbor/tree/main/packages/harbor-atif2otel): an optional Harbor plugin that converts ATIF trajectories into OpenTelemetry spans.
- [`python3Packages.harbor-langsmith`](https://github.com/harbor-framework/harbor/tree/main/packages/harbor-langsmith): an optional Harbor plugin providing LangSmith integration for Harbor jobs.
- [`python3Packages.dirhash`](https://github.com/andhus/dirhash-python): a directory hashing library required by Harbor.

Optional Harbor integrations are disabled by default and can be enabled through `harbor.override` like:
```nix
(pkgs.harbor.override {
  computer1Support = true;
  ec2Support = true;
  gkeSupport = true;
  wandbSupport = true;
  langsmithSupport = true;
  atif2otelSupport = true;
})
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/545885
base-commit: fad83cbb8bef3cdb5addccb35d08f79a174976e5
