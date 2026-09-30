From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.orjson: 3.11.9 -> 3.13.0
Date: Wed, 30 Sep 2026 21:57:14 +0000
Message-ID: <568793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568793
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package update to the latest release:
https://github.com/ijl/orjson/blob/3.13.0/CHANGELOG.md

Highlights: serialization implementation substantially rewritten; PyPI wheels
now published for Python 3.15. Note: 3.11.9 already raised the build
requirement to Rust 1.95, and current `rustc` in nixpkgs (1.99) satisfies
this.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. *(none exist for this package)*
  - [x] [Package tests] at `passthru.tests`. *(`mashumaro` and `ufolib2`
built and pass against orjson 3.12.0; `falcon`/`fastapi`/`gradio` left to
ofborg due to closure size. The package's own pytest suite also passes — it
runs as part of the build.)*
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core"
functionality.
- [ ] Ran `nixpkgs-review` on this PR. *(not run: 5,144 rebuilds — see
labels)*
- [x] Tested basic functionality of all binary files, usually in
`./result/bin/`. *(pure library, no binaries; verified `orjson.dumps`/`loads`
round-trip incl. numpy (`OPT_SERIALIZE_NUMPY`) and datetime serialization)*
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. *(minor version
bump; serialization rewrite is behavior-compatible per upstream changelog)*
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and
other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568793
base-commit: 832d830576571e1235d0641bdb32ff879c365faa
