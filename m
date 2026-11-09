From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] snouty: 0.9.1 -> 0.10.0, install docker-credential-snouty
Date: Mon, 09 Nov 2026 18:37:18 +0000
Message-ID: <585621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585621
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

snouty acts as a Docker credential helper for the Antithesis tenant registry when it is started as `docker-credential-snouty`, the name Docker and Podman run for a `credHelpers` entry. Upstream's shell installer and their own `package.nix` create that name as a symlink to `snouty`, and this does the same.

The package also failed to build on master. #537108 made cargoSetupHook set `LIBSQLITE3_SYS_USE_PKG_CONFIG` for every Rust build, so libsqlite3-sys now links the system sqlite instead of its bundled copy, and linking failed with `cannot find -lsqlite3`. The 0.9.1 bump was branched before that change landed. The first commit adds `sqlite` to `buildInputs`, and drops `openssl`, which snouty no longer depends on. snouty uses sqlite only for the FTS5 index behind `snouty docs`.

The last commit updates snouty from 0.9.1 to 0.10.0 ([changelog](https://github.com/antithesishq/snouty/releases/tag/v0.10.0)). snouty 0.10.0 depends on aws-lc-sys, and cargoSetupHook sets `AWS_LC_SYS_USE_SYSTEM`, so the commit adds `aws-lc` to `buildInputs`.

Each commit builds on x86_64-linux with all tests passing (1047 tests on 0.10.0). `docker-credential-snouty get` answers the helper protocol, and `snouty docs search` works against the live docs database.

This change was written with Claude Code (Claude Opus 5.5 and Claude Fable 5.2), and each commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585621
base-commit: 4cab54efd372e4ed7c1947a62b36553be1f465d6
