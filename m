From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fetchPnpmDeps: remove fetcherVersion = 1 and 2
Date: Mon, 25 May 2026 09:27:53 +0000
Message-ID: <523933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523933
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking #494184

Removes `fetchPnpmDeps`' `fetcherVersion = 1` and `2`, which were deprecated in 26.05 and scheduled for removal in 26.11. They now `throw` with a migration message, and the unreachable `fetcherVersion < 3` code paths are deleted (direct-to-`$out` store, the `> 1`/`>= 2` guards, the `cp` fallback and `|| echo 1` default in `pnpmConfigHook`/`serve.nix`). The `>= 4` SQLite-dump path is kept.

No in-tree package still uses v1/v2, and v3/v4 output is byte-identical — verified with `nix-build --check` on `bash-language-server` (v3) and `autobrr` (v4) — so no hashes change. Touches `pnpmConfigHook` (~195 rebuilds), hence `master`.

Plese review diff with hiden whitespaces diff
Split in two commits: (1) throw + docs/release note, (2) dead-code removal.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] `nix-build --check` confirms v3/v4 `pnpmDeps` rebuild byte-identical.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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

Assisted-by: claude-code with claude-opus-4-7[1m]-xhigh

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523933
base-commit: 78011ee1304137d0bd05c23b01a62a7e20ae88cc
