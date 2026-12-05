From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: org-stats
Date: Sat, 05 Dec 2026 19:52:39 +0000
Message-ID: <598078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598078
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

5e1206dbdd40812411172f3616112aaff48893be

### Introduction

Building **org-stats** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A org-stats && nix-build '<nixpkgs>' -A org-stats --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#org-stats && nix build nixpkgs#org-stats --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A org-stats)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#org-stats)
```
### Diffoscope log
```console
--- /nix/store/zqgalhjrf64ncsaw0m4s56kjqygrqq7p-org-stats-1.12.2
+++ /nix/store/zqgalhjrf64ncsaw0m4s56kjqygrqq7p-org-stats-1.12.2.check
│   --- /nix/store/zqgalhjrf64ncsaw0m4s56kjqygrqq7p-org-stats-1.12.2/share
├── +++ /nix/store/zqgalhjrf64ncsaw0m4s56kjqygrqq7p-org-stats-1.12.2.check/share
│ │   --- /nix/store/zqgalhjrf64ncsaw0m4s56kjqygrqq7p-org-stats-1.12.2/share/man
│ ├── +++ /nix/store/zqgalhjrf64ncsaw0m4s56kjqygrqq7p-org-stats-1.12.2.check/share/man
│ │ │   --- /nix/store/zqgalhjrf64ncsaw0m4s56kjqygrqq7p-org-stats-1.12.2/share/man/man1
│ │ ├── +++ /nix/store/zqgalhjrf64ncsaw0m4s56kjqygrqq7p-org-stats-1.12.2.check/share/man/man1
│ │ │ │   --- /nix/store/zqgalhjrf64ncsaw0m4s56kjqygrqq7p-org-stats-1.12.2/share/man/man1/org-stats.1.gz
│ │ │ ├── +++ /nix/store/zqgalhjrf64ncsaw0m4s56kjqygrqq7p-org-stats-1.12.2.check/share/man/man1/org-stats.1.gz
│ │ │ │ ├── org-stats.1
│ │ │ │ │ @@ -1,8 +1,8 @@
│ │ │ │ │ +.TH ORG-STATS 1 "2026-12-05" "org-stats" "Get the contributor stats summary from all repos of any given organization"
│ │ │ │ │ -.TH ORG-STATS 1 "2026-11-18" "org-stats" "Get the contributor stats summary from all repos of any given organization"
│ │ │ │ │  .SH NAME
│ │ │ │ │  org-stats - Get the contributor stats summary from all repos of any given organization
│ │ │ │ │  .SH SYNOPSIS
│ │ │ │ │  \fBorg-stats\fP [\fIoptions\&.\&.\&.\fP] [\fIargument\&.\&.\&.\fP]
│ │ │ │ │  .SH DESCRIPTION
│ │ │ │ │  org-stats can be used to get an overall sense of your org's contributors\&.
│ │ │ │ │  .PP
│ │ │ │ ├── stat {}
│ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │
│ │ │ │ │ +  Size: 1251         Blocks: 10         IO Block: 1536   regular file
│ │ │ │ │ -  Size: 1252         Blocks: 10         IO Block: 1536   regular file
│ │ │ │ │  Device: 0,36 Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │
│ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/598078
