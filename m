From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: texlive
Date: Thu, 09 Oct 2025 21:53:05 +0000
Message-ID: <450461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450461
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

f9655f7a6738f398d6beee3c98eb577727a50315

### Introduction

Building texlive multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A texlive && nix-build '<nixpkgs>' -A texlive --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#texlive && nix build nixpkgs#texlive --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A texlive)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#texlive)
```
### Diffoscope log
```console
--- /nix/store/zp8rbf62mkwqzzhxp1k93cb1swiam1ls-texlive-combined-minimal-2025.20250703
+++ /nix/store/zp8rbf62mkwqzzhxp1k93cb1swiam1ls-texlive-combined-minimal-2025.20250703.check
│   --- /nix/store/zp8rbf62mkwqzzhxp1k93cb1swiam1ls-texlive-combined-minimal-2025.20250703/share
├── +++ /nix/store/zp8rbf62mkwqzzhxp1k93cb1swiam1ls-texlive-combined-minimal-2025.20250703.check/share
│ │   --- /nix/store/zp8rbf62mkwqzzhxp1k93cb1swiam1ls-texlive-combined-minimal-2025.20250703/share/texmf-var
│ ├── +++ /nix/store/zp8rbf62mkwqzzhxp1k93cb1swiam1ls-texlive-combined-minimal-2025.20250703.check/share/texmf-var
│ │ │   --- /nix/store/zp8rbf62mkwqzzhxp1k93cb1swiam1ls-texlive-combined-minimal-2025.20250703/share/texmf-var/ls-R
│ │ ├── +++ /nix/store/zp8rbf62mkwqzzhxp1k93cb1swiam1ls-texlive-combined-minimal-2025.20250703.check/share/texmf-var/ls-R
│ │ │┄ Ordering differences only
│ │ │ @@ -1,88 +1,88 @@
│ │ │  % ls-R -- filename database for kpathsea; do not change this line.
│ │ │  
│ │ │  ./:
│ │ │  .:
│ │ │ -scripts
│ │ │ -ls-R
│ │ │ -fonts
│ │ │  web2c
│ │ │ +ls-R
│ │ │  tex
│ │ │ -
│ │ │ -./scripts:
│ │ │ -
│ │ │ -./fonts:
│ │ │ -map
│ │ │ -
│ │ │ -./fonts/map:
│ │ │ -dvips
│ │ │ -pdftex
│ │ │ -dvipdfmx
│ │ │ -
│ │ │ -./fonts/map/dvips:
│ │ │ -updmap
│ │ │ -
│ │ │ -./fonts/map/dvips/updmap:
│ │ │ -psfonts.map
│ │ │ -ps2pk.map
│ │ │ -builtin35.map
│ │ │ -download35.map
│ │ │ -psfonts_pk.map
│ │ │ -psfonts_t1.map
│ │ │ -
│ │ │ -./fonts/map/pdftex:
│ │ │ -updmap
│ │ │ -
│ │ │ -./fonts/map/pdftex/updmap:
│ │ │ -pdftex_ndl14.map
│ │ │ -pdftex_dl14.map
│ │ │ -pdftex.map
│ │ │ -
│ │ │ -./fonts/map/dvipdfmx:
│ │ │ -updmap
│ │ │ -
│ │ │ -./fonts/map/dvipdfmx/updmap:
│ │ │ -kanjix.map
│ │ │ +fonts
│ │ │ +scripts
│ │ │  
│ │ │  ./web2c:
│ │ │ -texmf.cnf
│ │ │ +updmap.cfg
│ │ │  pdftex
│ │ │ -tex
│ │ │ +fmtutil.cnf
│ │ │ +luahbtex
│ │ │  updmap.log
│ │ │ +texmf.cnf
│ │ │  luatex
│ │ │ -luahbtex
│ │ │ -updmap.cfg
│ │ │ -fmtutil.cnf
│ │ │ +tex
│ │ │  
│ │ │  ./web2c/pdftex:
│ │ │ -pdfetex.fmt
│ │ │  pdfetex.log
│ │ │ +etex.log
│ │ │  pdftex.fmt
│ │ │  etex.fmt
│ │ │ +pdfetex.fmt
│ │ │  pdftex.log
│ │ │ -etex.log
│ │ │  
│ │ │ -./web2c/tex:
│ │ │ -tex.log
│ │ │ -tex.fmt
│ │ │ +./web2c/luahbtex:
│ │ │ +luahbtex.log
│ │ │ +luahbtex.fmt
│ │ │  
│ │ │  ./web2c/luatex:
│ │ │ -dviluatex.log
│ │ │ +dviluatex.fmt
│ │ │  luatex.log
│ │ │ +dviluatex.log
│ │ │  luatex.fmt
│ │ │ -dviluatex.fmt
│ │ │  
│ │ │ -./web2c/luahbtex:
│ │ │ -luahbtex.fmt
│ │ │ -luahbtex.log
│ │ │ +./web2c/tex:
│ │ │ +tex.fmt
│ │ │ +tex.log
│ │ │  
│ │ │  ./tex:
│ │ │  generic
│ │ │  
│ │ │  ./tex/generic:
│ │ │  config
│ │ │  
│ │ │  ./tex/generic/config:
│ │ │ -language.dat.lua
│ │ │  language.dat
│ │ │  language.def
│ │ │ +language.dat.lua
│ │ │ +
│ │ │ +./fonts:
│ │ │ +map
│ │ │ +
│ │ │ +./fonts/map:
│ │ │ +dvipdfmx
│ │ │ +pdftex
│ │ │ +dvips
│ │ │ +
│ │ │ +./fonts/map/dvipdfmx:
│ │ │ +updmap
│ │ │ +
│ │ │ +./fonts/map/dvipdfmx/updmap:
│ │ │ +kanjix.map
│ │ │ +
│ │ │ +./fonts/map/pdftex:
│ │ │ +updmap
│ │ │ +
│ │ │ +./fonts/map/pdftex/updmap:
│ │ │ +pdftex_ndl14.map
│ │ │ +pdftex.map
│ │ │ +pdftex_dl14.map
│ │ │ +
│ │ │ +./fonts/map/dvips:
│ │ │ +updmap
│ │ │ +
│ │ │ +./fonts/map/dvips/updmap:
│ │ │ +builtin35.map
│ │ │ +psfonts_t1.map
│ │ │ +psfonts_pk.map
│ │ │ +psfonts.map
│ │ │ +ps2pk.map
│ │ │ +download35.map
│ │ │ +
│ │ │ +./scripts:
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450461
