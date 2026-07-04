From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] plane: init at 1.4.3
Date: Sat, 04 Jul 2026 13:21:15 +0000
Message-ID: <538373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538373
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages [Plane](https://plane.so), an open-source, self-hostable project management tool (Linear/Jira alike): issue tracking, cycles, modules, pages, analytics.

Rebased onto current `master`. The package is now **1.4.3** (was 1.3.1). The frontend uses pnpm 11, `pymongo` is gone, and the debug/error logs follow `PLANE_LOG_DIR`. `scout-apm` accepts nixpkgs `wrapt` 2.

Built `plane` and `plane.frontend` on aarch64-darwin. Evaluated `services.plane` for x86_64-linux with local PostgreSQL and Valkey.

There are no default reviewers (`7.no default reviewers`, `9.needs: reviewer`). Requesting a review.

## Summary

- `pkgs/by-name/pl/plane/package.nix`: Python API (Django + gunicorn/uvicorn) plus a `passthru.frontend` derivation building the pnpm/Turborepo frontend (web, admin, space, live apps).
- `nixos/modules/services/web-apps/plane.nix`: `services.plane` module — systemd services for API/worker/beat/frontend, optional local PostgreSQL and Valkey, an nginx virtual host.
- Three new Python dependencies: `django-crum`, `jsonmodels`, `scout-apm`.
- Release note in the 26.11 new-modules list.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

Added myself (`DannyDannyDanny`) as maintainer for the package, the module, and the three new Python dependencies.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538373
base-commit: dba22625f117ca6260546ff691ed5ba1e538b2f9
