From: "Shangshui0302" <Shangshui0302@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] strata: init at 1.2.1
Date: Sun, 04 Oct 2026 10:25:31 +0000
Message-ID: <570118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570118
X-GitHub-Login: Shangshui0302
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Strata](https://stratafiles.io/), a GTK4 file manager for Linux, built from [v1.2.1](https://github.com/lgse/strata/releases/tag/v1.2.1) and locked Cargo dependencies. The maintainer entry is a separate commit.

The package ships desktop metadata and FileChooser portal activation pointing at the GTK wrapper. FileManager1 stays opt-in under `share/strata`. The preview helpers include libraw; `xdg-terminal-exec` is on the application wrapper's PATH. RAR/CBR support is disabled by default; `strata.override { enableRar = true; }` enables it with `unfreeRedistributable` metadata. Updates remain package-managed, using the [upstream build switches](https://github.com/lgse/strata/blob/v1.2.1/docs/packaging.md#nix) and Nix installation marker. The changelog follows `finalAttrs.src.tag`.

**Since the previous revision:** [1.2.1](https://github.com/lgse/strata/compare/v1.2.0...v1.2.1) fixes media helpers on non-FHS systems. The new regression test needs `prlimit` on the test PATH. Four downstream test patches are now three: instead of returning early from three udiskie tests, filter only the two that poll the runtime installer, which is absent from a package-provided integration. The upstream no-write test and the package-row/refusal test now both run without that patch. The remaining patches cover namespace ownership in tests, filesystem metadata restrictions of the Nix build sandbox, and settings-search expectations with the updater disabled.

**Validation (1.2.1):** Built locally on x86_64-linux with sandboxing and syscall filtering enabled. Rust tests: **3816 passed, 0 failed, 18 ignored, 2 filtered**; install checks passed. The integrated derivation matches the tested one. Checked the installed version and desktop file; the installed media helper produced video preview frames, audio peaks, a storyboard and cover art with only FFmpeg/ffprobe on PATH and an absolute `prlimit`. The contributor also manually tested the candidate and reported no issues. Final-path formatting, evaluation and `nixpkgs-vet` passed. Aarch64 was evaluated, not built locally. No `nixpkgs-review` or RAR-enabled build is claimed for this revision; the earlier two-platform review was for 1.2.0.

**Automation disclosure:** Earlier work used Codex (gpt-6.1-sol) and DSH (deepseek-v4.1-flash). The 1.2.1 packaging, verification (including a Python smoke script) and PR text used pi (gpt-6.2-astra). The contributor tested the candidate and authorized publication after receiving the changes and test results.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/570118
base-commit: 243dd8d7ed5a61bb43fdc529d5ae568776935320
