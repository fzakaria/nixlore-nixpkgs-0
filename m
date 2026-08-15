From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tcl: Cross compile to MinGW and Cygwin
Date: Sat, 15 Aug 2026 15:42:41 +0000
Message-ID: <553016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553016
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tcl has two separate build systems, in `win` and `unix`, which makes it hard to avoid conditional soup here. Cygwin is not Windows for this purpose -- it is POSIX enough to use the `unix` one -- so this is really three configurations, not two. MinGW gets the `win` one: its own configure directory, a smaller set of options, `tclsh86.exe` rather than `tclsh8.6`, and a native `tcl` to run `install-msgs`, which is written in Tcl there.

`win` had no `--with-tzdata`, so nothing could tell it to skip the timezone data we already have. I filed https://core.tcl-lang.org/tcl/tktview/4bd630f167e6708a48656a4db0e1f8ba01a642c5 and Jan Nijtmans fixed it, so 9.0 takes a `fetchpatch` of the upstream commit (from the git mirror, the fossil original is behind captchas) and 8.6 a backport of the same option. Both touch only `configure.ac`/`configure.in` and `Makefile.in`, leaving the generated `configure` to `autoreconfHook`. `--with-tzdata=no` therefore works everywhere now, rather than being something the `win` build could not be told.

`configureFlags` is still a mess of version and platform gates, some of them mistakes rather than intent, but untangling it is a mass rebuild. I will do that separately to staging. Nothing here changes an existing native derivation: it is all gated on `isWindows` or `isCygwin`.

Assisted-by: Claude Code (Claude Opus 5)

## Things done

- Built on platform:
  - [x] x86_64-linux
     - [x] Mingw cross
     - [x] Cygwin cross
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/553016
base-commit: 1cc54f3923e94820b57529f5a1b7f30d1f8bcb2b
