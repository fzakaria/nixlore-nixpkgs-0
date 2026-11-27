From: "ThomShark" <ThomShark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nodecode: init at 0.1.22
Date: Fri, 27 Nov 2026 21:09:59 +0000
Message-ID: <594340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594340
X-GitHub-Login: ThomShark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds [nodecode](https://nodecode.ai), a self-modifying coding agent written in Common Lisp (MIT), packaged from source at 0.1.22 under `pkgs/by-name/no/nodecode`.

Packaging notes:

- The image is dumped with upstream's own `asdf:make :nodecode/bin`, and the `cells/` hub content is fetched at the revision the release's `cells/bundle.json` pins. `postPatch` fails the build when `cellsSrc.rev` and that pin disagree, so a version bump cannot silently ship mismatched cells.
- `dontStrip` and `dontPatchELF` are set because SBCL appends its core to the executable and rewriting ELF sections corrupts the core offset trailer.
- `installCheckPhase` runs the binary's own `trial` harness and fails unless every shipped cell (19 today) compiles and loads out of the read-only store with a writable `NODECODE_HOME`.
- Adds the Foresight Labs entry (`ThomShark`) to `maintainers/maintainer-list.nix`; its display name is the company's, not a person's.

### Automation disclosure

Prepared with LLM assistance: the derivation, this description and the checks below were produced with Nodecode CLI (Gemini 4 Neon) and Claude Code, and each commit carries an `Assisted-by:` trailer naming the agent. The review before submission covered the whole diff, both hashes, the build and the install check; @ThomShark of Foresight Labs is the maintainer accountable for the package.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR across x86_64-linux, aarch64-linux and aarch64-darwin (relaxed and strict sandbox): https://github.com/ThomShark/nixpkgs-review-gha/actions/runs/47681827055. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.

### Verification performed

- `nix-build -A nodecode` on x86_64-linux: `versionCheckHook` passed, and the `installCheckPhase` cell-load check reported `nodecode-trial-score 1` with all 19 cells loaded.
- Source hash and the `cells` pin matched the v0.1.22 tag independently (`nix-prefetch-url` and `cells/bundle.json`).
- `nixfmt --check`, `lib/tests/maintainers.nix` and `nix-instantiate --eval --strict` on `meta` all pass.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594340
base-commit: e1180ce4374588a2be60eb85c517d6481be07e2b
