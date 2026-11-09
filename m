From: "hencjo" <hencjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] jix: init at 0.1.0
Date: Mon, 09 Nov 2026 09:47:02 +0000
Message-ID: <585345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585345
X-GitHub-Login: hencjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Jix 0.1.0](https://github.com/hencjo/jix/releases/tag/jix-v0.1.0), a Nix-native Java dependency and build CLI with a standalone deterministic Maven resolver. Adds its upstream maintainer, @hencjo, in a separate commit.

Jix 0.1.0 requires native Nix 2.34.8. The build-only patch changes that exact check to nixpkgs' 2.34.9; it does not relax version checking or change the pinned upstream bindings revision. The original unpatched release source remains embedded for jix init, retaining its original project tooling pins. Package/runtime tests against 2.34.9 passed as detailed below.

Tests run on x86_64-linux:
- Sandboxed nix-build -A jix with allow-import-from-derivation=false: workspace Rust tests, fixture hash validation, Python differential suite, 13 Rust Maven differential tests and matrix Maven parity, using Maven 3.9.11 / Resolver 1.9.24.
- Installed --version, --help, and migrate --guide; passthru.tests.version.
- Upstream tools/test_project.py and tools/test_matrix.py using the installed package via JIX_TEST_BINARY.
- Upstream tools/test_templates.py with JIX_TEST_BINARY: thin, fat, shadow, multi-module and modules; initialization, IntelliJ configuration/regeneration, build, run, direct Nix parity, and ownership tests passed.
- Installed CLI init --template thin, lock, verify, build, and run without --jix-source; output: Hello from Jix!
- nixfmt --check, git diff --check, and lib/tests/maintainers.nix.

AI disclosure: OpenAI Codex (gpt-6.1-sol) generated the packaging changes, commit messages, and this draft, and selected/executed the automated tests. Both commits include Assisted-by trailers. ARM is declared but was not built locally. nixpkgs-review passed for jix and jix.tests.version on x86_64-linux against upstream master 485893c2dca4939cdb6ee4afd9458ee466387685.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585345
base-commit: 5f01ce8b9ae861c386bd74e2b0b854ef37748ac1
