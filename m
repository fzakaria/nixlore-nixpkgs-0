From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: openmoji-black
Date: Wed, 01 Apr 2026 22:27:29 +0000
Message-ID: <505840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505840
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

c6ea0df34119d5fcd196c54b77ec3463f090c4b4

### Introduction

Building **openmoji-black** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A openmoji-black && nix-build '<nixpkgs>' -A openmoji-black --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#openmoji-black && nix build nixpkgs#openmoji-black --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A openmoji-black)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#openmoji-black)
```
### Diffoscope log
```console
--- /nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0
+++ /nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0.check
Γöé   --- /nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0/share
Γö£ΓöÇΓöÇ +++ /nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0.check/share
Γöé Γöé   --- /nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0/share/fonts
Γöé Γö£ΓöÇΓöÇ +++ /nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0.check/share/fonts
Γöé Γöé Γöé   --- /nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0/share/fonts/truetype
Γöé Γöé Γö£ΓöÇΓöÇ +++ /nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0.check/share/fonts/truetype
Γöé Γöé Γöé Γöé   --- /nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0/share/fonts/truetype/OpenMoji-black-glyf.ttf
Γöé Γöé Γöé Γö£ΓöÇΓöÇ +++ /nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0.check/share/fonts/truetype/OpenMoji-black-glyf.ttf
Γöé Γöé Γöé Γöé Γö£ΓöÇΓöÇ showttf {}
Γöé Γöé Γöé Γöé ΓöéΓöä error from `showttf {}`:
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=1, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=2, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=3, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=4, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=5, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=6, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=7, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=8, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=9, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=10, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=11, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=12, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=13, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=14, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=15, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=16, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=17, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=18, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=19, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=20, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=21, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=22, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=23, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=24, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä Not aligned GID=25, pos=0x2a
Γöé Γöé Γöé Γöé ΓöéΓöä [ truncated after 25 lines; 10849 ignored ]
Γöé Γöé Γöé Γöé Γöé @@ -1,34 +1,34 @@
Γöé Γöé Γöé Γöé Γöé  version=1, numtables=11, searchRange=128 entrySel=3 rangeshift=48
Γöé Γöé Γöé Γöé Γöé  File Checksum =b1b0afba (should be 0xb1b0afba), diff=0
Γöé Γöé Γöé Γöé Γöé  GSUB checksum=ae9fd376 actual=ae9fd376 diff=0 offset=1387664 len=31488
Γöé Γöé Γöé Γöé Γöé  OS/2 checksum=44b70cef actual=44b70cef diff=0 offset=312 len=96
Γöé Γöé Γöé Γöé Γöé  cmap checksum=f8d048f0 actual=f8d048f0 diff=0 offset=29392 len=5824
Γöé Γöé Γöé Γöé Γöé  glyf checksum=9c021ef0 actual=9c021ef0 diff=0 offset=93020 len=1293357
Γöé Γöé Γöé Γöé Γöé +head checksum=d952bc4f actual=4beac893 diff=92b874dc offset=188 len=54
Γöé Γöé Γöé Γöé Γöé -head checksum=d94eeeaa actual=4bee9638 diff=92a07892 offset=188 len=54
Γöé Γöé Γöé Γöé Γöé  hhea checksum=096b080d actual=096b080d diff=0 offset=244 len=36
Γöé Γöé Γöé Γöé Γöé  hmtx checksum=c2e7ca5b actual=c2e7ca5b diff=0 offset=408 len=28984
Γöé Γöé Γöé Γöé Γöé  loca checksum=1430cd69 actual=1430cd69 diff=0 offset=35216 len=57804
Γöé Γöé Γöé Γöé Γöé  maxp checksum=391a075d actual=391a075d diff=0 offset=280 len=32
Γöé Γöé Γöé Γöé Γöé  name checksum=7adaaf7e actual=7adaaf7e diff=0 offset=1386380 len=1252
Γöé Γöé Γöé Γöé Γöé  post checksum=ffb60033 actual=ffb60033 diff=0 offset=1387632 len=32
Γöé Γöé Γöé Γöé Γöé  
Γöé Γöé Γöé Γöé Γöé  HEAD table (at 188)
Γöé Γöé Γöé Γöé Γöé  	Version=1
Γöé Γöé Γöé Γöé Γöé  	fontRevision=1
Γöé Γöé Γöé Γöé Γöé +	checksumAdj=72980c44
Γöé Γöé Γöé Γöé Γöé -	checksumAdj=729fa78e
Γöé Γöé Γöé Γöé Γöé  	magicNumber=5f0f3cf5 (0x5f0f3cf5, diff=0)
Γöé Γöé Γöé Γöé Γöé  	flags=3 baseline_at_0 lsb_at_0 
Γöé Γöé Γöé Γöé Γöé  	unitsPerEm=1024
Γöé Γöé Γöé Γöé Γöé  	create[0]=0
Γöé Γöé Γöé Γöé Γöé  	 create[1]=8ef45680
Γöé Γöé Γöé Γöé Γöé  	File created: Tue Jan  1 00:00:00 1980
Γöé Γöé Γöé Γöé Γöé  	modtime[0]=0
Γöé Γöé Γöé Γöé Γöé +	 modtime[1]=e5f421d1
Γöé Γöé Γöé Γöé Γöé +	File modified: Thu Apr  2 13:38:25 2026
Γöé Γöé Γöé Γöé Γöé -	 modtime[1]=e5f0542c
Γöé Γöé Γöé Γöé Γöé -	File modified: Mon Mar 30 16:24:12 2026
Γöé Γöé Γöé Γöé Γöé  	xmin=-7
Γöé Γöé Γöé Γöé Γöé  	ymin=-275
Γöé Γöé Γöé Γöé Γöé  	xmax=1370
Γöé Γöé Γöé Γöé Γöé  	ymax=1045
Γöé Γöé Γöé Γöé Γöé  	macstyle=0
Γöé Γöé Γöé Γöé Γöé  	lowestppem=6
Γöé Γöé Γöé Γöé Γöé  	fontdirhint=2 left to right and neutrals
Γöé Γöé Γöé Γöé Γö£ΓöÇΓöÇ ttx -o- {}
Γöé Γöé Γöé Γöé ΓöéΓöä error from `ttx -o- {}`:
Γöé Γöé Γöé Γöé ΓöéΓöä Dumping "/nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0.check/share/fonts/truetype/OpenMoji-black-glyf.ttf" to "<stdout>"...
Γöé Γöé Γöé Γöé ΓöéΓöä Dumping 'GlyphOrder' table...
Γöé Γöé Γöé Γöé ΓöéΓöä Dumping 'head' table...
Γöé Γöé Γöé Γöé ΓöéΓöä Dumping 'hhea' table...
Γöé Γöé Γöé Γöé ΓöéΓöä Dumping 'maxp' table...
Γöé Γöé Γöé Γöé ΓöéΓöä Dumping 'OS/2' table...
Γöé Γöé Γöé Γöé ΓöéΓöä Dumping 'hmtx' table...
Γöé Γöé Γöé Γöé ΓöéΓöä Dumping 'cmap' table...
Γöé Γöé Γöé Γöé ΓöéΓöä Dumping 'loca' table...
Γöé Γöé Γöé Γöé ΓöéΓöä Dumping 'glyf' table...
Γöé Γöé Γöé Γöé ΓöéΓöä Dumping 'name' table...
Γöé Γöé Γöé Γöé ΓöéΓöä Dumping 'post' table...
Γöé Γöé Γöé Γöé ΓöéΓöä Dumping 'GSUB' table...
Γöé Γöé Γöé Γöé Γöé @@ -14455,20 +14455,20 @@
Γöé Γöé Γöé Γöé Γöé      <GlyphID id="14449" name="glyph14449"/>
Γöé Γöé Γöé Γöé Γöé    </GlyphOrder>
Γöé Γöé Γöé Γöé Γöé  
Γöé Γöé Γöé Γöé Γöé    <head>
Γöé Γöé Γöé Γöé Γöé      <!-- Most of this table will be recalculated by the compiler -->
Γöé Γöé Γöé Γöé Γöé      <tableVersion value="1.0"/>
Γöé Γöé Γöé Γöé Γöé      <fontRevision value="1.0"/>
Γöé Γöé Γöé Γöé Γöé +    <checkSumAdjustment value="0x72980c44"/>
Γöé Γöé Γöé Γöé Γöé -    <checkSumAdjustment value="0x729fa78e"/>
Γöé Γöé Γöé Γöé Γöé      <magicNumber value="0x5f0f3cf5"/>
Γöé Γöé Γöé Γöé Γöé      <flags value="00000000 00000011"/>
Γöé Γöé Γöé Γöé Γöé      <unitsPerEm value="1024"/>
Γöé Γöé Γöé Γöé Γöé      <created value="Tue Jan  1 00:00:00 1980"/>
Γöé Γöé Γöé Γöé Γöé +    <modified value="Thu Apr  2 13:38:25 2026"/>
Γöé Γöé Γöé Γöé Γöé -    <modified value="Mon Mar 30 16:24:12 2026"/>
Γöé Γöé Γöé Γöé Γöé      <xMin value="-7"/>
Γöé Γöé Γöé Γöé Γöé      <yMin value="-275"/>
Γöé Γöé Γöé Γöé Γöé      <xMax value="1370"/>
Γöé Γöé Γöé Γöé Γöé      <yMax value="1045"/>
Γöé Γöé Γöé Γöé Γöé      <macStyle value="00000000 00000000"/>
Γöé Γöé Γöé Γöé Γöé      <lowestRecPPEM value="6"/>
Γöé Γöé Γöé Γöé Γöé      <fontDirectionHint value="2"/>
Γöé Γöé Γöé   --- /nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0/share/fonts/woff2
Γöé Γöé Γö£ΓöÇΓöÇ +++ /nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0.check/share/fonts/woff2
Γöé Γöé Γöé Γöé   --- /nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0/share/fonts/woff2/OpenMoji-black-glyf.woff2
Γöé Γöé Γöé Γö£ΓöÇΓöÇ +++ /nix/store/ifvadnrkpsj8rd99qs52xrmiwkqp72gg-openmoji-16.0.0.check/share/fonts/woff2/OpenMoji-black-glyf.woff2
```
### Notify maintainers

@999eagle @fgaz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505840
