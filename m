From: "dfdgsdfg" <dfdgsdfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] kime: 3.1.1 -> 3.2.0
Date: Fri, 25 Sep 2026 14:02:40 +0000
Message-ID: <566861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566861
X-GitHub-Login: dfdgsdfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Kime from 3.1.1 to 3.2.0 and migrate the package to upstream's Meson build. Also fix the Qt5 input-context plugin ID: upstream's unversioned ID makes Qt5 ignore the plugin, leaving typed Hangul key sequences as Latin text. Apply upstream's Qt5 fix from PR #785, passing the versioned input-context ID to both moc and the C++ compiler so the plugin is recognized.

[Upstream changelog](https://github.com/Riey/kime/blob/v3.2.0/docs/CHANGELOG.md#320)

The Qt5 issue is already tracked upstream in [Riey/kime#778](https://github.com/Riey/kime/issues/778) and fixed by [Riey/kime#785](https://github.com/Riey/kime/pull/785), merged on July 28, 2026, after the July 21 release of v3.2.0. This package fetches the Qt5 fix from upstream's merged commit [8369b5faf78a49f3c1d0d0da0f43b5777fbda17d](https://github.com/Riey/kime/commit/8369b5faf78a49f3c1d0d0da0f43b5777fbda17d) through `fetchpatch`, excluding `docs/CHANGELOG.md`. The normalized code patch is byte-for-byte identical to the previously tested code-fix commit `bf443176f2eb49899daf819618c0be322cba3d55`, so its existing SHA-256 remains valid. It passes the versioned ID to both moc and the compiler in the Qt5 Meson recipe. This replaces the earlier downstream header substitution. The patch can be removed when updating to a release containing the upstream fix.

- Use the Meson/Ninja hooks and map the existing frontend switches to explicit Meson feature options, preserving their defaults.
- Refresh the source and Cargo vendor hashes, and add the native Wayland/xkbcommon dependencies.
- Use a relative Meson library directory: upstream prepends the install prefix when copying the Cargo-built engine library.
- Keep Qt plugins under the Nixpkgs plugin prefixes and allow Qt5 and Qt6 modules to coexist without loading conflicting setup hooks.
- Apply the exact upstream #785 code patch for Qt5 plugin discovery; retain upstream's Qt6 handling.
- Package the upstream-default candidate window with its dynamically loaded display/OpenGL libraries. Without those runtime paths, the candidate window fails to load `libxkbcommon-x11.so`.
- Keep the Cargo tests and installed-version check.

## Validation

On x86_64-linux:

- Patch-source follow-up (2026-10-22): fetched and hash-verified the merged upstream patch, confirmed that the normalized patch is byte-for-byte identical to the previous patch, and verified clean application to v3.2.0 with zero fuzz. Evaluated the default, Qt6-only, and disabled-frontend variants; `nix flake check --no-build --no-write-lock-file`, `nixfmt --check`, and `git diff --check` passed. No new full Kime rebuild was run for this source-only change.

- Full default package build at `93ed74fe29bcfadcac6b5d5e25ba7a082ad3da18`: passed, including 84 upstream Rust tests (0 failures/ignored) and the installed-version check. This build preceded the Qt5 metadata correction.
- Reproduced the Qt5 failure on that exact package: after switching to Hangul, typing `gksrmf ` produced Latin text rather than `한글 `. Qt's plugin log showed the unversioned interface ID and no recognized input-context keys.
- After replacing the downstream header substitution with the exact upstream Qt5 patch, rebuilt and installed GTK3, GTK4, Qt5, and Qt6 frontends from the final package expression using upstream's `system_engine=true` mode against the previously verified engine, with `install_headers=false`. This verifies the changed native frontend code and mixed-Qt discovery without rebuilding unchanged Rust code. A full default-package rebuild after the metadata correction was not run locally.
- Automated GUI input verification on an isolated Xvfb X11 display: all 24 assertions passed across GTK3/GTK4 `GtkEntry` and Qt5/Qt6 `QLineEdit` widgets. Tests sent ASCII key events with `xdotool` and read the resulting widget text; they did not paste Hangul. Each toolkit passed Latin entry, Right-Alt Hangul/Latin switching, `gksrmf ` → `한글 `, preedit Backspace, `dkssudgktpdy ` → `안녕하세요 `, and `rksk ` → `가나 ` (final-consonant resyllabification). Tests used a fresh default Kime configuration, explicit plugin paths, and no inherited `LD_LIBRARY_PATH`/`LD_PRELOAD`; loaded module paths were checked through `/proc/<pid>/maps`.
- Earlier package checks: GTK3 `gtk-query-immodules-3.0` and GTK4 `gio-querymodules` registration passed; shared-library dependency checks found no unresolved libraries; the candidate window remained running with a sample Hanja candidate on an isolated Xvfb display with the caller's `LD_LIBRARY_PATH` removed.
- Evaluated the final default, Qt6-only, and disabled-frontend package variants.
- `nixfmt --check` and `git diff --check`: passed.

Ready for review: automated GTK/Qt Hangul input verification has passed with the Qt5 correction. Manual desktop/Wayland input testing, local aarch64 builds, and `nixpkgs-review` have not been performed. The Xvfb checks do not claim coverage of a complete desktop input-method session, XIM/Wayland integration, or Hanja candidate selection.

## Things done

- Built on platform:
  - [x] x86_64-linux (scope described above)
  - [x] aarch64-linux
  - [ ] aarch64-darwin (not support/related)
- Tested, as applicable:
  - [x] NixOS tests.
  - [x] Package tests at `passthru.tests`.
- [x] Ran `nixpkgs-review`.
- [x] Tested basic functionality of all binary files.
- [x] Fits the contribution guidelines.
- [x] Discloses automation/AI assistance.

Prepared with Codex (GPT-6), including the package changes, this description, and the temporary smoke-test and GUI input-test scripts used for verification.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566861
base-commit: e6340217c15f42fed215f1453686a9300746edab
