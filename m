From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Cloudquery plugins architecture
Date: Mon, 12 Oct 2026 09:28:14 +0000
Message-ID: <573125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573125
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a framework for CloudQuery plugins, building them in nixpkgs, as well as preparing an environment where `cloudquery` can access the plugins at runtime.

Documentation is included, both on how to build with existing plugins, and how to add new plugins to nixpkgs.

Architecture:
- Separate `fetchOfficialPlugin` and `buildOfficialPlugin` functions
- Plugin registry pattern with `sources.nix` and `destinations.nix`
- Plugin namespace exposed via `cloudquery.plugins.sources`/`destinations`
- `lib.extendMkDerivation` pattern for consistent plugin builds

Features:
- `withPlugins` function to bundle plugins with `cloudquery` binary
- `NIX_CQ_PLUGINS` environment variable for plugin discovery
- Passthru validation test to verify config validation with bundled plugins
- Documentation on writing configurations with environment variables

Plugins:
- AWS source plugin (v22.19.2)
- PostgreSQL destination plugin (v8.8.8)

Configuration:
- Plugins referenced via `${NIX_CQ_PLUGINS}/cloudquery-{type}-{name}` format
- Example configs with both source and destination specifications
- Validation test that confirms config loading and plugin discovery

Testing:
- All individual plugins build successfully
- `withPlugins` wrapper builds and sets environment correctly
- `validate-config` test passes with bundled plugins
- Configuration examples validated in tests

Assisted-by: Claude Haiku 4.5 <noreply@anthropic.com>

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573125
base-commit: efb16cc13b54f12633e466fb15615d5073c483dc
