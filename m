From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.XMLTwig: fix cross-compiled xml_grep interpreter
Date: Wed, 14 Oct 2026 19:56:25 +0000
Message-ID: <574123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574123
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compiling XMLTwig can leave the installed `xml_grep` script pointing to build-machine miniperl. The source script is patched for build use, then copied into the output; automatic shebang fixup preserves that existing store path. The installed utility therefore uses the wrong interpreter for host-platform Perl modules.

Refresh the shebang immediately after copying the script with `patchShebangs --host --update`, only when the build platform cannot execute the host platform. A shell-only passthru check reads the installed first line and verifies the host Perl path and original `-w` flag without executing target code. The change stays within the existing XMLTwig declaration.

Validation:

- Evaluated native and AArch64 cross derivations with import-from-derivation disabled. The native derivation and `postInstall` bytes are identical to the original package.
- Ran the evaluated cross `postInstall` and actual automatic shebang hook against an existing cross-installed script. The shell check rejects build miniperl, accepts the corrected host path, and rejects a missing `-w` flag. All script bytes after the first line remain unchanged.
- Ran the same shell check against an existing native output successfully. No target interpreter was executed.
- Nix formatting and whitespace checks pass. The AArch64 cross package build and both native and AArch64 cross `passthru.tests.runtimeInterpreter` builds pass. Native `xml_grep` XML selection passes. `nixpkgs-review` remains pending.

[PR #95623](https://github.com/NixOS/nixpkgs/pull/95623) addressed an earlier Perl output/path issue; this change refreshes the copied executable's interpreter.

AI assistance: OpenAI Codex, GPT-6, was used for research, implementation, focused regression checks, independent source review and this description. The contributor has reviewed this revision.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574123
base-commit: 94a5d51b53ed6fade7b8c20a7d07d4559da815ac
