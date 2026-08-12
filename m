From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/prometheus-exporters/snowflake: init
Date: Wed, 12 Aug 2026 21:07:40 +0000
Message-ID: <552038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552038
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a NixOS module `services.prometheus.exporters.snowflake` for [snowflake-prometheus-exporter](https://github.com/grafana/snowflake-prometheus-exporter) (the package itself landed in #550203), wiring it into the standard `services.prometheus.exporters` framework — systemd unit, dedicated user/group, and firewall options.

Options:
- `account`, `username`, `warehouse` (required) — the Snowflake connection parameters, passed as flags.
- `role` — defaults to `ACCOUNTADMIN`.
- `privateKeyFile` (optional) — RSA private key for key-pair auth, wired to the service via {manpage}`systemd.exec(5)` credentials (`LoadCredential` + `--private-key-path=%d/...`), so the key is read only by the exporter and works under `DynamicUser` without landing in the Nix store.
- `environmentFile` (optional) — supplies secrets without exposing them in the store or on the command line: `SNOWFLAKE_EXPORTER_PASSWORD` for password auth, or `SNOWFLAKE_EXPORTER_PRIVATE_KEY_PASSWORD` for an encrypted key.
- Standard framework options (`port`, default `9975`; `listenAddress`; `openFirewall`; `extraFlags`; …).

Includes a hermetic NixOS test in `nixos/tests/prometheus-exporters.nix` that boots the exporter with key-pair auth and asserts its landing page is served. (The `/metrics` scrape is intentionally not exercised: the collector queries Snowflake synchronously and would block on the driver's login timeout with no reachable server. Booting already exercises config validation and the `LoadCredential`/`environmentFile` wiring.)

> Disclosure: this pull request summary was drafted with assistance from Claude Code (Claude Opus 4.8). All changes were reviewed and tested by me, and the commit carries an `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests) — the new `snowflake` case starts the exporter and checks it serves; passing on x86_64-linux.
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review#usage) on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/` — the NixOS test starts `prometheus-snowflake-exporter.service` and confirms it serves.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552038
base-commit: ab01518857c0164135a87c9ea7ccf1d3ce9e151d
