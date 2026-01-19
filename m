From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] groff: 1.23.0 -> 1.24.1
Date: Mon, 19 Jan 2026 21:35:13 +0000
Message-ID: <481765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481765
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

* ~~Update gnulib since groff 1.24.x depends on it (I'm curious to see what implications for other packages arise from this)~~
* Adapt to upstream source tree changes, e.g. pdfroff was removed
* Replace `lib.getBin` with `lib.getExe` and `lib.getExe'`
* Add `enableUrwFonts` option to include URW fonts for a more complete (PDF) typesetting experience
* ~~Include URW fonts to improve available fonts for PDF output (❓ are we okay with this? FYI: not including URW fonts leads to a build error, which has been [reported upstream](https://mail.gnu.org/archive/html/groff/2026-01/msg00076.html))~~
* Add `--enable-year2038` to `configureFlags` (❓ are we okay with this?)
* Remove `--with-awk` from `configureFlags` as it was [removed upstream](https://cgit.git.savannah.gnu.org/cgit/groff.git/commit/?id=f107252c3c0d3b70236e0db5a56238a406231bf5)
* Rename `--with-appresdir` to `--with-appdefdir` in `configureFlags` as it was [renamed upstream](https://cgit.git.savannah.gnu.org/cgit/groff.git/commit/?id=775ffb86589a0fd1e16d329ade6ebc81e859363a)
* Introduce `finalAttrs`
* Remove superfluous `${pname}`
* Use `--replace-fail` instead of `--replace`

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481765
base-commit: 6700d238aec51853637813869616d8f6b58a53e2
