From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nanopb: fix generator scripts failing to import the nanopb module
Date: Mon, 07 Dec 2026 07:50:16 +0000
Message-ID: <598646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598646
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #511619

`nanopb_generator.py`, `nanopb_generator` and `protoc-gen-nanopb` in `nanopb.generator` could not import the `nanopb` python module:

- `wrapPythonPrograms` reads `pythonPath`, not `propagatedBuildInputs`, so the wrappers never added `nanopb-proto` to the path.
- `nanopb_generator.py` was copied in *after* `wrapPythonPrograms`, so it wasn't wrapped at all, which is the failure reported in the issue.

Changes:

- Add `nanopb-proto` to `pythonPath` and wrap all three scripts.
- Make `nanopb_generator` and `protoc-gen-nanopb` import `nanopb.generator.nanopb_generator` instead of the sibling `nanopb_generator.py`, which is now a bash wrapper.
- Put `protoc` on the wrapper `PATH`. Without it, the standalone generator fails with `FileNotFoundError: 'protoc'`.

Tested on aarch64-darwin with a clean environment (`env -i PATH=/usr/bin:/bin`): `nanopb_generator.py t.proto`, `nanopb_generator t.proto` and `protoc --plugin=protoc-gen-nanopb=... --nanopb_out=.` all generate `t.pb.{c,h}`. `nix-build -A nanopb.tests` passes.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [Package tests] at `passthru.tests`.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598646
base-commit: e497a77da5768c4597a382b54a12587900e96a82
