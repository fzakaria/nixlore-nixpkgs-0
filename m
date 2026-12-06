From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: updatecli
Date: Sun, 06 Dec 2026 00:12:22 +0000
Message-ID: <598138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598138
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

5e1206dbdd40812411172f3616112aaff48893be

### Introduction

Building **updatecli** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A updatecli && nix-build '<nixpkgs>' -A updatecli --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#updatecli && nix build nixpkgs#updatecli --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A updatecli)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#updatecli)
```
### Diffoscope log
```console
--- /nix/store/x1jn6cqbjbc8rjc3wg09ix6spxgc87p5-updatecli-0.125.0
+++ /nix/store/x1jn6cqbjbc8rjc3wg09ix6spxgc87p5-updatecli-0.125.0.check
│   --- /nix/store/x1jn6cqbjbc8rjc3wg09ix6spxgc87p5-updatecli-0.125.0/share
├── +++ /nix/store/x1jn6cqbjbc8rjc3wg09ix6spxgc87p5-updatecli-0.125.0.check/share
│ │   --- /nix/store/x1jn6cqbjbc8rjc3wg09ix6spxgc87p5-updatecli-0.125.0/share/man
│ ├── +++ /nix/store/x1jn6cqbjbc8rjc3wg09ix6spxgc87p5-updatecli-0.125.0.check/share/man
│ │ │   --- /nix/store/x1jn6cqbjbc8rjc3wg09ix6spxgc87p5-updatecli-0.125.0/share/man/man1
│ │ ├── +++ /nix/store/x1jn6cqbjbc8rjc3wg09ix6spxgc87p5-updatecli-0.125.0.check/share/man/man1
│ │ │ │   --- /nix/store/x1jn6cqbjbc8rjc3wg09ix6spxgc87p5-updatecli-0.125.0/share/man/man1/updatecli.1.gz
│ │ │ ├── +++ /nix/store/x1jn6cqbjbc8rjc3wg09ix6spxgc87p5-updatecli-0.125.0.check/share/man/man1/updatecli.1.gz
│ │ │ │ ├── updatecli.1
│ │ │ │ │ @@ -1,8 +1,8 @@
│ │ │ │ │ +.TH UPDATECLI 1 "2026-12-06" "updatecli" "Updatecli is a declarative dependency manager command line tool"
│ │ │ │ │ -.TH UPDATECLI 1 "2026-11-29" "updatecli" "Updatecli is a declarative dependency manager command line tool"
│ │ │ │ │  .SH NAME
│ │ │ │ │  updatecli - Updatecli is a declarative dependency manager command line tool
│ │ │ │ │  .SH SYNOPSIS
│ │ │ │ │  \fBupdatecli\fP [\fIoptions\&.\&.\&.\fP] [\fIargument\&.\&.\&.\fP]
│ │ │ │ │  .SH DESCRIPTION
│ │ │ │ │  .PP
│ │ │ │ │  Updatecli is a declarative dependency manager command line tool\&.
```
### Notify maintainers

@croissong @loispostula @lunkentuss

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
GitHub: https://github.com/NixOS/nixpkgs/issues/598138
