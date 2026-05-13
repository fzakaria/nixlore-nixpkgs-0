From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/bazarr: add settings option
Date: Wed, 13 May 2026 06:10:59 +0000
Message-ID: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #507378 [at @rhoriguchi's request](https://github.com/NixOS/nixpkgs/pull/507378#issuecomment-4432953846), implementing the env-var approach we discussed there.

Adds a declarative `services.bazarr.settings` option that flows through to Bazarr as `DYNACONF_*` environment variables at startup. Bazarr uses Dynaconf internally, so this leverages its native env-var overlay (env values take precedence over the on-disk `config.yaml` at load time) instead of introducing a second merge mechanism on top.

Secret values use the `_secret` marker (e.g. `auth.apikey._secret = "/run/secrets/bazarr-apikey";`) to load contents from a file via systemd's `LoadCredential=`. `pkgs.replace-secret` substitutes the value at startup; secret contents never reach the Nix store. Marker shape is validated at module-eval time via `lib.types.attrTag` + `lib.types.externalPath`.

`services.bazarr.listenPort` is moved to `services.bazarr.settings.general.port` via `mkRenamedOptionModule`; existing configurations continue working. This also incidentally fixes a pre-existing bug where the NixOS-configured port wasn't reflected in Bazarr's UI: the old module passed the port via the `--port` CLI flag, which overrode the actual bind port but left `settings.general.port` (the value the UI reads) at the stale on-disk value. The new path writes through `settings.general.port` directly via the `DYNACONF_*` env var, so the UI and the actual listener now agree.

Two declared defaults differ from upstream: `general.auto_update` is locked off (`readOnly = true`; Nix manages the package), and `analytics.enabled` defaults to `false` (privacy). Documented in the 26.11 release notes.

Tested via a two-machine NixOS test exercising every value type the emitter handles (bool, int, float, string, list, null, `_secret`), plus values at different depths, plus an override-conflict subtest that mutates `config.yaml` between stop and start to verify env vars actually win on restart.

Note: the test VM logs ERROR lines for bazarr's update/announcement checks against Github/jsdelivr. Expected, since the VM has no external network and these checks fail gracefully.

cc @diogotcorreia.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519655
base-commit: 575941f57ac6308dd39abef7803410b8c0d2a67b
