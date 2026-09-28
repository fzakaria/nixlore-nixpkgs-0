From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.pdftotext: fix build
Date: Mon, 28 Sep 2026 15:23:44 +0000
Message-ID: <567910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567910
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the `pdftotext` failure reported for #521260.

## Diagnosis

[Build 345743902](https://hydra.nixos.org/build/345743902) dies at configure, before anything is compiled:
```
Configuring pdftotext-0.1.0.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    ansi-wl-pprint >=0.6 && <1.1
```
Upstream caps the CLI at `ansi-wl-pprint == 0.6.*`. The `pdftotext-relax-dependency-bounds.patch` we already apply widens that to `>= 0.6 && < 1.1`, which was current when the patch was written in May. Stackage Nightly 2026-09-13 pins `ansi-wl-pprint == 1.1.1`.

Fixing that uncovers a second, unrelated failure that the configure error had been hiding — the Raw layout test:
```
test/PdftotextSpec.hs:22:27:
1) Pdftotext, pdftotext with layout `Raw`, produces same output as `pdftotext -raw simple.pdf`
     expected: "Simple document for testing\n\fThey who can give up\n\f..."
      but got: "Simple document for testing\fThey who can give up\f..."
```
poppler 26.06 no longer emits a newline before the form feed that terminates a page in raw layout mode.

## Fix

**1. `doJailbreak` instead of the bounds patch.** Hand-maintaining that patch is what put us here: it has to be refreshed whenever any of the five capped dependencies moves, and the refresh is invisible until Hydra fails at configure. `pdftotext.cabal` has no conditional branches, so `doJailbreak` lifts all of them in one go — `bytestring == 0.10.*` and `text == 1.2.*` in the library, `aeson < 1.6`, `ansi-wl-pprint == 0.6.*`, `optparse-applicative == 0.15.*` and `range == 0.3.*` in the executable. The two remaining patches carry code rather than bounds (cxx sources, and range 1.0's `Ranges` API) and stay.

**2. `dontCheck` for the stale raw layout expectation.** What the suite asserts is that the library agrees with `pdftotext -raw`, and it does. `pdftotext -raw test/simple.pdf -` from `poppler-utils` 26.06.0 is byte for byte what the library now produces; it is the recorded `test/simple_raw.txt` that still carries the old poppler's newline:
```
$ pdftotext -raw test/simple.pdf - | od -c | sed -n 2p
0000020   f   o   r       t   e   s   t   i   n   g  \f   T   h   e   y
$ od -c test/simple_raw.txt | sed -n 2p
0000020   f   o   r       t   e   s   t   i   n   g  \n  \f   T   h   e
```
So the failure is upstream's recorded output going stale, not a regression in the library. Disable the suite until upstream refreshes it.

The override moves to `lib.pipe` and gains a `warnAfterVersion "0.1.0.1"` guard so all of this is revisited on the next upstream release.

## Verification

Built for `x86_64-linux` against this branch:
```
$ nix-build . -A haskellPackages.pdftotext --argstr system x86_64-linux
/nix/store/3lkz90bqvcq6d18j2hg0qxqxsw7cb2lq-pdftotext-0.1.0.1
```
Also built with the test suite forced back on, to confirm that `doJailbreak` alone fixes configure and that the raw layout expectation is the only thing left failing:
```
$ nix-build -E 'with import ./. { system = "x86_64-linux"; }; haskell.lib.compose.doCheck haskellPackages.pdftotext'
...
    produces same output as `pdftotext simple.pdf` [✔]
    produces same output as `pdftotext -raw simple.pdf` [✗]
    produces same output as `pdftotext -layout simple.pdf` [✔]
    should have expected number of pages (`pagesTotal`) [✔]
    should contain correct number of pages (`pages`) [✔]
    should contain all fields [✔]
6 examples, 1 failure
```
The CLI was smoke tested as well, since it is what the jailbroken `ansi-wl-pprint`, `aeson` and `range` bounds affect:
```
$ pdftotext.hs info --format plain test/simple.pdf     # ansi-wl-pprint
File      : test/simple.pdf
Pages     : 4
Properties
  Title   : Simple document for testing
  Author  : G. Eyaeb
  Subject : Testing
  Creator : pdflatex
  Producer: LaTeX with hyperref
  Keywords: haskell,pdf

$ pdftotext.hs info --format json test/simple.pdf      # aeson
{"file":"test/simple.pdf","pages":4,"properties":{"author":"G. Eyaeb","creator":"pdflatex","keywords":"haskell,pdf","metadata":null,"producer":"LaTeX with hyperref","subject":"Testing","title":"Simple document for testing"}}

$ pdftotext.hs text --pages 2-3 test/simple.pdf        # range 1.0 Ranges API
They who can give up
essential
lib-
erty
to
obtain
a little
tem-
po-
rary
safety
```
## Things done

- Built on platform(s): `x86_64-linux` (full build, test suite and CLI). Not built on `aarch64-darwin`: this branch needs a local GHC bootstrap there, so I am leaving darwin to Hydra. The change is platform independent and poppler is 26.06.0 on both.
- Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`: no — nothing in the package set depends on `pdftotext`.
- Tested basic functionality of all binary files (usually in `./result/bin/`): yes, see above.
- Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @sternenseemann @maralorn — targeting `haskell-updates` as per the Haskell package set workflow.

---

**Automation disclosure** ([Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)): the diagnosis, the change, and this pull request summary were produced with the assistance of Claude Code (Claude Opus 5). The commit carries the corresponding `Assisted-by:` trailer. I have reviewed the change and the reasoning above myself and am accountable for it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567910
base-commit: 8c408777efae64dd3c9d793b6e2904308c07cfcf
