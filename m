From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mismatch between build-time and runtime for some Emacs builtin packages
Date: Sat, 24 Jan 2026 18:42:39 +0000
Message-ID: <483425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483425
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Emacs builtin packages are also available on popular ELPAs.  For example, `flymake-1.3.7` is a builtin package of Emacs 30.2 and multiple versions of `flymake` (currently latest version is 1.4.3) are also available on [GNU ELPA][1].  Let's call these builtin packages "problematic packages".

Problematic packages may or may not be listed as dependencies by other packages.  If a package does not list problematic packages as dependencies, it is built against builtin problematic packages.  If problematic packages are pulled into the Emacs closure, there can be a version mismatch between build-time and runtime problematic packages, which  causes runtime error.

For example, `corfu-20251222.1050` is built against the builtin `flymake-1.3.7`.  If `flymake-1.4.3` is pulled in at runtime, there is [runtime error][2].  More examples can be found in a [similar issue][3] of Guix by @hpfr.

The fix is to use the same problematic packages at both build-time and runtime, either the builtin ones or external ones (ones on popular ELPAs).

Here is the reproducible example and two possible fixes for the `corfu` [issue][2] caused by `flymake`:

  Click me
```elisp
;; debug.el
(progn
  (require 'consult-flymake)
  (setopt trusted-content :all)
  (vertico-mode)
  (flymake-mode))
;; (consult-flymake)
```
```nix
# default.nix
let
  nixpkgs = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/e4bae1bd10c9c57b2cf517953ab70060a828ee6f.tar.gz";
    sha256 = "sha256:09qwbfkvk3jmqlpgis4v1m1fmh7zffi8drybb03mjqa95bynbs99";
  };
  pkgs = import nixpkgs {
    config = { };
    overlays = [ ];
  };

  mkEmacs =
    emacs: overlay:
    (emacs.pkgs.overrideScope overlay).withPackages (epkgs: [
      epkgs.consult
      epkgs.flymake
      epkgs.vertico
    ]);

  myEmacs = pkgs.emacs;
  myEmacsWoNativecomp = myEmacs.override { withNativeCompilation = false; };

  # compile consult using builtin flymake-1.3.7
  # run consult with external flymake-1.4.3
  badOverlay = final: prev: { };
  # fix 1: always use builtin flymake-1.3.7
  goodOverlay1 = final: prev: { flymake = null; };
  # fix 2: always use external flymake-1.4.3
  goodOverlay2 = final: prev: {
    consult = prev.consult.overrideAttrs (old: {
      packageRequires = old.packageRequires or [ ] ++ [ final.flymake ];
    });
  };
in
{
  emacsNativeBad = mkEmacs myEmacs badOverlay;
  emacsNativeGood1 = mkEmacs myEmacs goodOverlay1;
  emacsNativeGood2 = mkEmacs myEmacs goodOverlay2;
  emacsByteBad = mkEmacs myEmacsWoNativecomp badOverlay;
  emacsByteGood1 = mkEmacs myEmacsWoNativecomp goodOverlay1;
  emacsByteGood2 = mkEmacs myEmacsWoNativecomp goodOverlay2;
}
```
After I finish writing this issue, I find the exact issue has already been discussed in #66303 a few years ago by @tadfisher, @oxij and @akirak.

cc other Emacs people: @adisbladis @AndersonTorres @panchoh

[1]: https://elpa.gnu.org/packages/flymake.html
[2]: https://github.com/minad/consult/issues/1231
[3]: https://codeberg.org/guix/guix/issues/1055

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483425
