From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Tue, 04 Aug 2026 18:51:53 +0000
Message-ID: <549249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Package [qaul](https://qaul.net) / [qaul.net](https://github.com/qaul/qaul.net): internet-independent wireless mesh communication (AGPLv3).

- **`qauld`**: Rust workspace binaries (`qauld`, `qaul-cli`, `qauld-ctl`) plus `liblibqaul.so`
- **`qaul`**: Flutter Linux desktop UI, loads `liblibqaul` from the `qauld` package (same LD_LIBRARY_PATH approach as `sideswap` / `cwtch-ui`)
- **`services.qauld`**: NixOS module for a headless community node (port 9229, state under `/var/lib/qauld`)

Upstream does not ship `Cargo.lock` (gitignored); a generated lockfile is vendored under `pkgs/by-name/qa/qauld/`. Git dep hashes cover `qaul/noise-rust`.

## AI disclosure

Grok 4.6 using grok-build

## Things done

- Built on platform:
  - [x] x86_64-linux (`qauld` only)
  - [ ] aarch64-linux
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
  - [x] Module addition: when adding a new NixOS module. *(pending full verification before marking ready)*
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy] (commits carry `Assisted-by:` trailers; human review of packaging structure against existing nixpkgs patterns).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/549249
base-commit: aa88e342b757ea13a06cb6f7fc8c00a8e1d2bb64
