From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] withlang: init at 0.14.4
Date: Tue, 26 May 2026 10:35:03 +0000
Message-ID: <524407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524407
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package: [With](https://github.com/withlang-dev/with) is a self-hosted systems programming language whose compiler is written in With and compiles itself.

Initial packaging at the latest upstream release, v0.14.4.

## Implementation notes

The compiler bootstraps from a pre-built aarch64-darwin seed binary published on the upstream release page; the rest of the build is driven by the upstream `with build` graph defined in `.w` sources.

`WITH_VERSION` is exported in `preBuild` because the v0.14.4 release tag's `src/version` file still reads `v0.13.1` (upstream error).

`platforms = [ "aarch64-darwin" ]`: upstream v0.14.3+ ships Linux x86_64 runtime sources (`rt/linux_x86_64.w`) and an ELF link path (`src/compiler/Link.w:link_stage_make_linux_llvm_link_command`), but that path hardcodes FHS-only probes (`/lib64/ld-linux-x86-64.so.2`, `/usr/lib/x86_64-linux-gnu/crt*.o`, `/usr/lib/gcc/x86_64-linux-gnu/N`) with no env-var override; none of these resolve in the nix sandbox or on NixOS. Linux will be added once upstream supports env-driven path overrides (RFE in flight).

### AI Disclosure

This package was authored with assistance from Claude Opus 4.7 under opencode.
Reviewed and verified locally by the maintainer.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests` (`passthru.tests.smoke` compiles and runs hello-world).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality (N/A: this is a new application package, not changes to nixpkgs lib or build infrastructure).
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality: `./result/bin/with version` reports `with v0.14.4`; full upstream `make test` suite runs in `checkPhase`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524407
base-commit: 9fc549ab1fde44eb47c748924b6c161b5740ce9f
