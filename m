From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/prometheus-exporters/yace: init
Date: Wed, 12 Aug 2026 17:18:48 +0000
Message-ID: <551955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551955
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a NixOS module `services.prometheus.exporters.yace` for [yet-another-cloudwatch-exporter](https://github.com/prometheus-community/yet-another-cloudwatch-exporter) (the package itself landed in #547172), wiring it into the standard `services.prometheus.exporters` framework — systemd unit, dedicated user/group, and firewall options.

Options:
- `configFile` (required) — path to the YACE config defining which CloudWatch metrics to scrape.
- `environmentFile` (optional) — supplies AWS credentials via a systemd `EnvironmentFile`, keeping them out of the world-readable Nix store. Not needed on EC2 with an IMDS instance role.
- Standard framework options (`port`, default `5000`; `listenAddress`; `openFirewall`; `extraFlags`; …).

Includes a hermetic NixOS test in `nixos/tests/prometheus-exporters.nix` that boots the exporter with a dummy config and asserts `/metrics` serves on port 5000.

> Disclosure: this pull request summary was drafted with assistance from Claude Code (Claude Opus 4.8). All changes were reviewed and tested by me, and the commit carries an `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests) — the new `yace` case boots the exporter with a dummy config and asserts `/metrics` on port 5000; passing on x86_64-linux.
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review#usage) on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/` — the NixOS test starts `prometheus-yace-exporter.service` and confirms it serves metrics.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551955
base-commit: 823b3eadcc0577c7f7b321d939cd665a1d766167
