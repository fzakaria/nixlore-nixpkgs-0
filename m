From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tcl: Give Cygwin the import library it says it has
Date: Thu, 27 Aug 2026 18:49:36 +0000
Message-ID: <557124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557124
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tclConfig.sh` on Cygwin says `-L${libdir} -ltcl8.6`, and upstream confirms that is right: "The normal way on Cygwin is to have a cygtcl9.x.dll in /usr/bin and a libtcl9.x.dll.a file in /usr/lib." 9.0's `unix` build system does exactly that, and the `win` build system has always done the Mingw equivalent, but 8.6's `unix` one builds no import library at all --- so `-ltcl8.6` finds nothing and linking against Tcl fails outright. `pkgsCross.x86_64-pc-cygwin.sqlite`, which links the Tcl extension, is one casualty.

Upstream fixed this for 9.0 in check-in `1685fee268dcf133` and never backported it, so `fetchpatch` that check-in for 8.6. Only the path needs adjusting --- 9.0 has `unix/configure.ac` where 8.6 still has `unix/configure.in` --- which `decode` does; the hunks themselves apply as they are. Patching `configure.in` means regenerating `configure`, so `autoreconfHook` now runs for Cygwin too, on the branch that gets the patch.

https://core.tcl-lang.org/tcl/tktview/17960b80db

With an import library in `lib` on both branches, the unversioned convenience link can be what Mingw's already is --- `libtcl.dll.a` pointing at the versioned import library --- rather than a `.dll` symlink in `lib` pointing off into `bin`. That drops `linkDir` and `dllPrefix`.

Native and Mingw derivations are unchanged, hash for hash.

Assisted-by: Claude Code (Claude Opus 5)

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/557124
base-commit: d763eda6ba53e2f6b7944938a252abab161dbe03
