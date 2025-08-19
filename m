From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: xz.man
Date: Tue, 19 Aug 2025 08:01:18 +0000
Message-ID: <434932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434932
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

fbcf476f790d8a217c3eab4e12033dc4a0f6d23c

### Introduction

Building **PACKAGENAME** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A xz.man && nix-build '<nixpkgs>' -A xz.man --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#xz^man && nix build nixpkgs#xz^man --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A xz.man)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#xz^man)
```
Likely an instance of #434930

### Diffoscope log
```console
--- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man
+++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check
│   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share
├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share
│ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man
│ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man
│ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/de
│ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/de
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/de/man1
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/de/man1
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/de/man1/lzmainfo.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/de/man1/lzmainfo.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "lzmainfo.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "lzmainfo.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/de/man1/xz.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/de/man1/xz.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xz.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xz.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/de/man1/xzdec.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/de/man1/xzdec.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzdec.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzdec.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/de/man1/xzdiff.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/de/man1/xzdiff.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzdiff.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzdiff.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/de/man1/xzgrep.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/de/man1/xzgrep.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzgrep.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzgrep.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/de/man1/xzless.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/de/man1/xzless.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzless.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzless.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/de/man1/xzmore.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/de/man1/xzmore.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzmore.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzmore.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/fr
│ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/fr
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/fr/man1
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/fr/man1
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/fr/man1/lzmainfo.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/fr/man1/lzmainfo.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "lzmainfo.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "lzmainfo.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/fr/man1/xz.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/fr/man1/xz.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xz.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xz.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/fr/man1/xzdec.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/fr/man1/xzdec.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzdec.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzdec.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/fr/man1/xzless.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/fr/man1/xzless.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzless.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzless.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/it
│ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/it
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/it/man1
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/it/man1
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/it/man1/lzmainfo.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/it/man1/lzmainfo.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "lzmainfo.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "lzmainfo.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/it/man1/xz.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/it/man1/xz.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xz.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xz.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/it/man1/xzdec.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/it/man1/xzdec.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzdec.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzdec.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/it/man1/xzdiff.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/it/man1/xzdiff.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzdiff.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzdiff.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/it/man1/xzgrep.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/it/man1/xzgrep.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzgrep.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzgrep.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/it/man1/xzless.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/it/man1/xzless.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzless.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzless.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/it/man1/xzmore.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/it/man1/xzmore.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzmore.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzmore.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ko
│ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ko
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ko/man1
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ko/man1
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ko/man1/lzmainfo.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ko/man1/lzmainfo.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "lzmainfo.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "lzmainfo.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ko/man1/xz.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ko/man1/xz.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xz.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xz.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ko/man1/xzdec.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ko/man1/xzdec.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzdec.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzdec.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ko/man1/xzdiff.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ko/man1/xzdiff.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzdiff.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzdiff.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ko/man1/xzgrep.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ko/man1/xzgrep.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzgrep.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzgrep.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ko/man1/xzless.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ko/man1/xzless.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzless.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzless.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ko/man1/xzmore.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ko/man1/xzmore.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzmore.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzmore.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/man1
│ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/man1
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/man1/lzmainfo.1.gz
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/man1/lzmainfo.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "lzmainfo.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "lzmainfo.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/man1/xz.1.gz
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/man1/xz.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "xz.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "xz.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/man1/xzdec.1.gz
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/man1/xzdec.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "xzdec.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "xzdec.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/man1/xzdiff.1.gz
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/man1/xzdiff.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "xzdiff.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "xzdiff.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/man1/xzgrep.1.gz
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/man1/xzgrep.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "xzgrep.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "xzgrep.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/man1/xzless.1.gz
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/man1/xzless.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "xzless.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "xzless.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/man1/xzmore.1.gz
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/man1/xzmore.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "xzmore.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "xzmore.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/pt_BR
│ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/pt_BR
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/pt_BR/man1
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/pt_BR/man1
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/pt_BR/man1/lzmainfo.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/pt_BR/man1/lzmainfo.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "lzmainfo.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "lzmainfo.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/pt_BR/man1/xz.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/pt_BR/man1/xz.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xz.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xz.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/pt_BR/man1/xzdec.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/pt_BR/man1/xzdec.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzdec.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzdec.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/pt_BR/man1/xzless.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/pt_BR/man1/xzless.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzless.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzless.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ro
│ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ro
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ro/man1
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ro/man1
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ro/man1/lzmainfo.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ro/man1/lzmainfo.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "lzmainfo.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "lzmainfo.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ro/man1/xz.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ro/man1/xz.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xz.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xz.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ro/man1/xzdec.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ro/man1/xzdec.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzdec.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzdec.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ro/man1/xzdiff.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ro/man1/xzdiff.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzdiff.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzdiff.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ro/man1/xzgrep.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ro/man1/xzgrep.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzgrep.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzgrep.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ro/man1/xzless.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ro/man1/xzless.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzless.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzless.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/ro/man1/xzmore.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/ro/man1/xzmore.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzmore.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzmore.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/sr
│ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/sr
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/sr/man1
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/sr/man1
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/sr/man1/lzmainfo.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/sr/man1/lzmainfo.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "lzmainfo.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "lzmainfo.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/sr/man1/xz.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/sr/man1/xz.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xz.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xz.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/sr/man1/xzdec.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/sr/man1/xzdec.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzdec.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzdec.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/sr/man1/xzdiff.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/sr/man1/xzdiff.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzdiff.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzdiff.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/sr/man1/xzgrep.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/sr/man1/xzgrep.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzgrep.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzgrep.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/sr/man1/xzless.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/sr/man1/xzless.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzless.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzless.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/sr/man1/xzmore.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/sr/man1/xzmore.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzmore.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzmore.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/uk
│ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/uk
│ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/uk/man1
│ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/uk/man1
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/uk/man1/lzmainfo.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/uk/man1/lzmainfo.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "lzmainfo.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "lzmainfo.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/uk/man1/xz.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/uk/man1/xz.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xz.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xz.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/uk/man1/xzdec.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/uk/man1/xzdec.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzdec.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzdec.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/uk/man1/xzdiff.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/uk/man1/xzdiff.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzdiff.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzdiff.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/uk/man1/xzgrep.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/uk/man1/xzgrep.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzgrep.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzgrep.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/uk/man1/xzless.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/uk/man1/xzless.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzless.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzless.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
│ │ │ │ │   --- /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man/share/man/uk/man1/xzmore.1.gz
│ │ │ │ ├── +++ /nix/store/k32nm3ir5h3sf8kbk6nj8yf5rr8bzlfh-xz-5.8.1-man.check/share/man/uk/man1/xzmore.1.gz
│ │ │ │ │ ├── filetype from file(1)
│ │ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ │ -gzip compressed data, was "xzmore.1", last modified: Mon Jul 14 07:50:48 2025, from Unix
│ │ │ │ │ │ +gzip compressed data, was "xzmore.1", last modified: Tue Aug 19 07:59:06 2025, from Unix
```
### Notify maintainers

@svanderburg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/434932
