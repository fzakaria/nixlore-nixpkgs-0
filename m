From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/documentation/modular-services: discover services via introspection
Date: Sat, 11 Apr 2026 23:08:04 +0000
Message-ID: <509117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509117
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the hand-maintained list of modular services in `documentation.nixos.extraModules` with a walk of `pkgs` that picks up any package exposing `passthru.services`.

Replaces the hand-maintained list in `nixos/modules/misc/documentation/modular-services.nix` with a walk of `pkgs` that automatically picks up any package exposing
`passthru.services`. New modular services no longer need a manual entry in the
documentation module to appear in the rendered manual.

Inspired by the introspection approach used in `nixos-search`
(NixOS/nixos-search@dae57bd).

supersedes #508577.

## How it works

- `discoveredServices` walks `builtins.attrNames pkgs`, `tryEval`s each package, and collects every attr under `.services` that is an attrset (service modules ride on `passthru`, so the enclosing package is typically a derivation - that is allowed; individual service entries must not be derivations).
- `fingerprint` keys each service module on the sorted list of `_file` paths from its `imports`. `lib.modules.importApply` attaches `_file` to its result, so all packages that re-export the same service module fingerprint identically.
- `dedupedServices` groups entries by `moduleName` + fingerprint and keeps the one with the alphabetically-shortest `pkgName`. Entries that cannot be fingerprinted are kept individually.
- The resulting attrset feeds `documentation.nixos.extraModules` using the same `"<imports = [ pkgs.X.services.Y ]>"` naming convention the manual rendering already relies on, so no downstream changes are needed.

Verified via `nix-instantiate` that a NixOS eval currently discovers exactly `pkgs.ghostunnel.services.default`, `pkgs.php.services.default` (with `php81`..`php85` collapsed onto `php`), and `pkgs.snid.services.default` - matching the previous hand-maintained set.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

disclaimer i used a coding agent in the creation of this patch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509117
base-commit: 86ab6aea5099ecae02ef2331cfd3f1d53362f1db
