From: "voland62" <voland62@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vital: add a headless loader install check
Date: Tue, 10 Nov 2026 16:49:47 +0000
Message-ID: <586250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586250
X-GitHub-Login: voland62
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a headless install check for Vital's standalone executable. It invokes
the binary's ELF interpreter with `--list` after fixup, so a broken loader
mapping makes the build fail instead of producing a package that segfaults
at startup. It does not open a display, initialize audio, or read user settings.
The check is gated on the build platform being able to execute host binaries.

This was motivated by an actual startup regression with patchelf 0.19.2 on
Nixpkgs `0bb2eedc20e4739f29e8045034f2828ad7054f8f`: ELF fixup succeeded, but
the loader faulted in `dl_main` while updating `DT_DEBUG` in a read-only
mapping. The same check passes when packaging Vital with patchelf 0.15.2,
which is selected by the master revision used for this PR. No workaround
alignment flag or runtime dependency change is proposed here.

### Validation

- Regression sensitivity: on the affected dependency revision, the check
  fails with SIGSEGV using the default patchelf 0.19.2. It passes when the
  same recipe is packaged with patchelf 0.15.2.
- Built against master `3002d2bd240a83b40d03e5d278c7f6bd4d26f614` on
  `x86_64-linux`: the install check passes without changing ELF alignment.
  The resulting standalone executable also runs `Vital --help` successfully.
- `nixfmt --check` and `git diff --check` pass.
- This is a loader check, not a test of audio output or long-running use.

Automation disclosure: OpenAI Codex (GPT-6) assisted with debugging, the
patch, commit message, this description, and temporary validation commands.
The complete regression check is included in the diff.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586250
base-commit: 1c6b2d6e0bc6860a091d5c177506bf74c4685dcf
