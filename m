From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nodebb: init at 4.15.1
Date: Mon, 24 Aug 2026 13:55:59 +0000
Message-ID: <556079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[NodeBB](https://nodebb.org/) 4.15.1. Node.js forum with ActivityPub (NGI0 Core / Commons).

- Package via `buildNpmPackage`. Upstream has no lockfile (`install/package.json` only); `package-lock.json` is vendored and updated with `nix-update --generate-lockfile`.
- Extra plugins: `pkgs.nodebb.withPackages (ps: [ ... ])`.
- `services.nodebb`: PostgreSQL by default. `createLocally` uses peer auth on `/run/postgresql`. Redis works too. Mongo is external-only (SSPL).
- NixOS tests for postgres and redis (`nixosTests.nodebb`, `nixosTests.nodebb-redis`).

Based on the ngipkgs packaging (prince213). NGI tracker: https://github.com/ngi-nix/projects/issues/115

## AI disclosure

Grok 4.6 using grok-build. I reviewed the package, module, and tests against existing nixpkgs Node.js / service patterns (misskey, flarum, ngipkgs NodeBB).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. *(evaluate; VM run still pending)*
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. *(CLI starts; full setup needs a writable state dir)*
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy] (commits carry `Assisted-by:` trailers).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/556079
base-commit: 48fd7d75523cf2223e527e0c8c8642134682697f
