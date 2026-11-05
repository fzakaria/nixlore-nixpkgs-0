From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_rmlint:_2.10.2_=E2=86=92_2.11.0?=
Date: Thu, 05 Nov 2026 08:09:07 +0000
Message-ID: <583508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583508
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #583321 .

Changelog upstream:
- https://github.com/sahib/rmlint/releases#release-v2.10.3
- https://github.com/sahib/rmlint/releases#release-v2.10.4
- https://github.com/sahib/rmlint/releases#release-v2.11.0

Notable changes:
- The build system's `Install` prefix handling changed from `--prefix=` to `PREFIX=`
- The `SConstruct` now runs its config checks and commands with a deliberately restricted sub-process environment; the local `scons-nix-env.patch` was updated to also pass through the `NIX_*` variables nixpkgs' cc-wrapper relies on.
- The bundled fix https://github.com/sahib/rmlint/commit/f0ca57ec is contained in v2.11.0, so the `fetchpatch` was dropped.
- The manpage is no longer compressed upstream, making the `docs/SConscript` gzip workaround unnecessary (fixupPhase still gzips it).
- Shredder GUI is now built and installed as a Python wheel:
  - build tooling added: `python3.pkgs.build`, `python3.pkgs.installer`, `python3.pkgs.setuptools`
  - nixpkgs' Python ships an `EXTERNALLY-MANAGED` marker, so `--allow-externally-managed` is now passed to scons for the GUI install
- Removed the stale `polkit` buildInput: [upstream removed its Polkit requirement](https://github.com/sahib/rmlint/issues/613)

### Disclosure
This PR was prepared with an AI agent (OpenCode running GLM-5.3-Flash): research (upstream build system, changelog, patch provenance), draft code and PR text.

Reviewed by hand and validated by:
- building `rmlint` headless from this tree
- `rmlint -VV` duplicate-detection smoke test, `rmlint --version` output check

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583508
base-commit: 72eaffa1920fcee9e899299d58bf06f2d345ec53
