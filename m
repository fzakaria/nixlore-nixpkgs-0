From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Fri, 25 Sep 2026 22:53:40 +0000
Message-ID: <566996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds upon #545022, which added `crossover` for aarch64-darwin only, to
add x86_64-linux support alongside it. The two are merged into a single
`package.nix`: one `src` attrset keyed by `stdenv.hostPlatform.system`, and
a `linux`/`darwin` derivation pair selected at the bottom of the file.
Maintainers from both are kept.

The Linux side unpacks CodeWeavers' demo rpm and wraps the CrossOver GUI
with its GTK/Python runtime deps, including PyGObject and pycairo (its own
GTK-support check calls `gi.require_foreign('cairo')` and treats a failure
as "GTK 3 support missing"), adds an XDG desktop entry, and patches up the
bundled Wine build:

- RUNPATH entries for libraries Wine `dlopen()`s rather than links (audio,
  fonts, GL, printing), which `autoPatchelf` can't find on its own since
  they carry no `DT_NEEDED` entry.
- Two small compat shims for SONAMEs nixpkgs doesn't ship:
  `libcapi20.so.3` (stubbed; the obsolete ISDN CAPI 2.0 library) and
  `libpcap.so.0.8` (a pre-1.0 SONAME alias for what nixpkgs ships as
  `libpcap.so.1`).
- A perl shebang fix plus a wrapper-identity fix, since the perl launchers
  read their own name from `$0` and otherwise mistake themselves for a
  winelib app called `.wine-wrapped` after `makeWrapper` renames them.
- A workaround for Python 3.14 defaulting `multiprocessing` to
  `forkserver`, which pickles the worker target and breaks CrossOver's
  GTK-holding worker processes (`cannot pickle '_thread.lock' object`);
  forced back to `fork`.
- A second `autoPatchelf` pass, correctly resolved against
  `pkgsi686Linux` (via `addAutoPatchelfSearchPath`, since
  `autoPatchelfLibs` isn't writable from `postFixup`), so the rpm's
  bundled 32-bit Wine works for win32 bottles.

Both platforms share the same `passthru.updateScript`, which reads
CodeWeavers' stable redirect endpoints instead of scraping HTML.

This also supersedes #464408, my own earlier WIP PR for this package, opened
before #545022 (the Mac-only version) was merged. Closing that one in favour
of this rebased, non-draft version rather than force-pushing over its
history.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Built and ran `wine --version` locally on x86_64-linux; `ldd` on the bundled
32-bit Wine `.so`s (e.g. `winex11.so`, `winealsa.so`) resolves cleanly with
no missing dependencies. Not yet tested against a real CrossOver license or
a full Windows app install. aarch64-darwin is untouched from the prior
merged package and wasn't rebuilt here (no Darwin hardware available).

> This PR was drafted with assistance from Claude Code (claude-sonnet-5),
> under my review, per the [automation/AI policy]. See the `Assisted-by`
> trailer on the commit for the disclosure on that side.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566996
base-commit: 955b66f5b01fc94893f6dcc054b48cfc3dcf885c
