From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: gotop
Date: Mon, 26 Oct 2026 21:42:57 +0000
Message-ID: <579403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579403
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

02c087f3fe673c9e317f206a627cb6b910336dbe

### Introduction

Building **gotop** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A gotop && nix-build '<nixpkgs>' -A gotop --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#gotop && nix build nixpkgs#gotop --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A gotop)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#gotop)
```
### Diffoscope log
```console
--- /nix/store/l47p79vha16wbzg0rnbcaaaa81bip5cn-gotop-4.2.0-man
+++ /nix/store/l47p79vha16wbzg0rnbcaaaa81bip5cn-gotop-4.2.0-man.check
│   --- /nix/store/l47p79vha16wbzg0rnbcaaaa81bip5cn-gotop-4.2.0-man/share
├── +++ /nix/store/l47p79vha16wbzg0rnbcaaaa81bip5cn-gotop-4.2.0-man.check/share
│ │   --- /nix/store/l47p79vha16wbzg0rnbcaaaa81bip5cn-gotop-4.2.0-man/share/man
│ ├── +++ /nix/store/l47p79vha16wbzg0rnbcaaaa81bip5cn-gotop-4.2.0-man.check/share/man
│ │ │   --- /nix/store/l47p79vha16wbzg0rnbcaaaa81bip5cn-gotop-4.2.0-man/share/man/man1
│ │ ├── +++ /nix/store/l47p79vha16wbzg0rnbcaaaa81bip5cn-gotop-4.2.0-man.check/share/man/man1
│ │ │ │   --- /nix/store/l47p79vha16wbzg0rnbcaaaa81bip5cn-gotop-4.2.0-man/share/man/man1/gotop.1.gz
│ │ │ ├── +++ /nix/store/l47p79vha16wbzg0rnbcaaaa81bip5cn-gotop-4.2.0-man.check/share/man/man1/gotop.1.gz
│ │ │ │ ├── gotop.1
│ │ │ │ │ @@ -1,8 +1,8 @@
│ │ │ │ │ +.TH "gotop" 1 "October 26, 2026" "v4.2.0" ""
│ │ │ │ │ -.TH "gotop" 1 "October 9, 2026" "v4.2.0" ""
│ │ │ │ │  .SH NAME
│ │ │ │ │  gotop
│ │ │ │ │  \- A terminal based graphical activity monitor, inspired by gtop and vtop
│ │ │ │ │  .SH SYNOPSIS
│ │ │ │ │  gotop  [\-\-remote-name ] [\-\-remote-url ] [\-\-remote-refresh ] [\-c|\-\-color default] [\-S|\-\-graphscale 7] [\-v|\-V|\-\-version] [\-p|\-\-percpu] [\-\-no-percpu] [\-a|\-\-averagecpu] [\-\-no-averagecpu] [\-\-fahrenheit] [
\-\-celsius] [\-s|\-\-statusbar] [\-\-no-statusbar] [\-r|\-\-rate 1s] [\-l|\-\-layout default] [\-i|\-\-interface all] [\-x|\-\-export ] [\-\-mbps] [\-\-bytes] [\-\-test] [\-\-no-test] [\-C ] [\-\-nvidia] [\-\-no-nvidia] [\-\-list ] [\-\-
write-config] [\-h|\-\-help] [\-\-version]
│ │ │ │ │  .SH DESCRIPTION
│ │ │ │ │  gotop shows system information in a terminal UI. It can be configured to have
```
### Notify maintainers

@magnetophon

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579403
