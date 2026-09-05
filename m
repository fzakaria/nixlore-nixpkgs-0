From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] peazip: keep system backends when configuration is incomplete
Date: Sat, 05 Sep 2026 11:49:06 +0000
Message-ID: <560192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560192
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `conf.txt` ends before the `[use system 7z]` line, PeaZip stops reading it before the `HSYSBIN` override runs, so `sys7zlin` keeps its default of 0 and PeaZip looks for bundled backends under `res/bin`, which this package doesn't ship. Every backend dispatches on `sys7zlin`, so this isn't specific to 7z.

The recipe already forces `HSYSBIN = 2`. This adds one `--replace-fail` to the existing postPatch so both `sys7zlin:=0;` defaults use `HSYSBIN` instead. No patch file and no conditionals.

`passthru.tests.system-backends` extracts zip, 7z and zst archives with a fresh and a truncated config, using only the package's existing `_7zz` and `zstd` inputs. All six cases pass with this change; on unpatched master the truncated zip case times out (exit 124).

Related to #554615. The reporter hasn't confirmed that their config was truncated, so this fixes the mechanism, not necessarily their exact case.

Prepared with Claude Code (Claude Opus 5.5); earlier revisions used Codex (GPT-6). The commit has an `Assisted-by` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/560192
base-commit: a5109f695346c40128226cc6d1ac83863d7ac9d1
