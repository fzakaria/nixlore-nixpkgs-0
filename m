From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: backport loaddefs-gen fixes
Date: Fri, 06 Nov 2026 11:35:48 +0000
Message-ID: <583977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Emacs 31, loaddefs-gen does not handle macros that should be expanded when used in autoload forms correctly if the file autoloads are generated for is not on load-path. This problem can be triggered by melpa2nix. An example affected package is `emacs.pkgs.typst-ts-mode`:
```
loaddefs-gen: loading file typst-ts-compile (for define-compilation-mode)
Warning (emacs): loaddefs-gen: load error
        (file-missing "Cannot open load file" "No such file or directory" "typst-ts-compile")
```
Compilation does not error out, but the resulting
typst-ts-mode-autoloads.el contains a call of `define-compilation-mode`: that macro is not autoloaded, so the resulting autoloads file will fail to load if compile.el is not loaded first.

Apply three upstream commits to loaddefs-gen that fix this (see https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81819):

- loaddefs-gen-full-path.patch fixes the "not on load-path" problem
- loaddefs-gen-compressed-el.patch fixes a related problem where libraries bundled with Emacs do not load during autoload generation if the .el files are compressed, a problem the previous patch exposes
- loaddefs-gen-full-path-regression.patch fixes a regression in the first patch (a change to the signature of `make-autoload`)

With these applied, typst-ts-mode-autoloads.el contains the expansion of `define-compilation-mode`, as intended.

These commits were not backported to the Emacs 31 branch upstream, but apply cleanly (there have been no further changes to loaddefs-gen).

(This was reported downstream, see via https://github.com/marienz/nix-doom-emacs-unstraightened/issues/148: in addition to manually confirming this fixes typst-ts-mode, I ran nix-doom-emacs-unstraightened's tests with this PR applied to confirm autoload generation did not obviously regress.)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/583977
base-commit: aaa4df07e84903c57f264e5b39682ac0c2039d16
