From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cpa-usage-keeper: init at 2.0.3
Date: Tue, 03 Nov 2026 00:01:33 +0000
Message-ID: <582476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582476
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[CPA Usage Keeper](https://github.com/Willxup/cpa-usage-keeper) keeps usage history and a quota dashboard for [CLIProxyAPI](https://github.com/router-for-me/CLIProxyAPI) (`cliproxyapi` in nixpkgs).

The recipe follows upstream's Dockerfile. The Vite frontend under `web/` is built with `buildNpmPackage` on Node 24 as `passthru.frontend` and copied into `web/dist`, which `web/static.go` embeds with `//go:embed all:dist`. `./cmd/server` is built with CGO for `mattn/go-sqlite3`, renamed to `cpa-usage-keeper` as in upstream's image, and stamped through `internal/version.Version`. Keeping the frontend in `passthru` lets `nix-update --subpackage frontend` refresh its `npmDepsHash`.

## Testing

- Built on x86_64-linux; `versionCheckHook` passes (`cpa-usage-keeper --version` prints `2.0.3`).
- Started it against an unreachable CLIProxyAPI: it serves the embedded web UI, creates its SQLite database and logs the expected connection errors.
- This recipe, at 2.0.1, runs my CLIProxyAPI usage ledger on an x86_64-linux server.
- `ci/nixpkgs-vet.sh master` passes.

I packaged this with oh-my-pi (Claude Opus 5.5 orchestrating GPT-6.1), which also ran the builds and smoke tests above. It stays a draft until I've reviewed the recipe and tested it myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582476
base-commit: e9e416f63934dc386bcf2e5848a84668213c68c8
