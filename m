From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: cortex-tools
Date: Wed, 04 Nov 2026 11:13:43 +0000
Message-ID: <583149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583149
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

31e42a378942f2fc1988b2114c0c727ed18761b1

### Introduction

Building **cortex-tools** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A cortex-tools && nix-build '<nixpkgs>' -A cortex-tools --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#cortex-tools && nix build nixpkgs#cortex-tools --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A cortex-tools)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#cortex-tools)
```
### Diffoscope log
```console
--- /nix/store/223sifgf5ccy4xlp8w3gdj639yh15ih4-cortex-tools-0.21.1
+++ /nix/store/223sifgf5ccy4xlp8w3gdj639yh15ih4-cortex-tools-0.21.1.check
│   --- /nix/store/223sifgf5ccy4xlp8w3gdj639yh15ih4-cortex-tools-0.21.1/share
├── +++ /nix/store/223sifgf5ccy4xlp8w3gdj639yh15ih4-cortex-tools-0.21.1.check/share
│ │   --- /nix/store/223sifgf5ccy4xlp8w3gdj639yh15ih4-cortex-tools-0.21.1/share/man
│ ├── +++ /nix/store/223sifgf5ccy4xlp8w3gdj639yh15ih4-cortex-tools-0.21.1.check/share/man
│ │ │   --- /nix/store/223sifgf5ccy4xlp8w3gdj639yh15ih4-cortex-tools-0.21.1/share/man/man1
│ │ ├── +++ /nix/store/223sifgf5ccy4xlp8w3gdj639yh15ih4-cortex-tools-0.21.1.check/share/man/man1
│ │ │ │   --- /nix/store/223sifgf5ccy4xlp8w3gdj639yh15ih4-cortex-tools-0.21.1/share/man/man1/cortextool.1.gz
│ │ │ ├── +++ /nix/store/223sifgf5ccy4xlp8w3gdj639yh15ih4-cortex-tools-0.21.1.check/share/man/man1/cortextool.1.gz
│ │ │ │ ├── cortextool.1
│ │ │ │ │ @@ -414,18 +414,18 @@
│ │ │ │ │  .TP
│ │ │ │ │  \fB--read-timeout=30s\fR
│ │ │ │ │  timeout for read requests
│ │ │ │ │  .TP
│ │ │ │ │  \fB--selector="up"\fR
│ │ │ │ │  PromQL selector to filter metrics on. To return all metrics '{__name__!=""}' can be used.
│ │ │ │ │  .TP
│ │ │ │ │ +\fB--from="2026-11-04T09:57:41Z"\fR
│ │ │ │ │ -\fB--from="2026-10-21T20:15:19Z"\fR
│ │ │ │ │  Start of the time window to select metrics.
│ │ │ │ │  .TP
│ │ │ │ │ +\fB--to="2026-11-04T10:57:41Z"\fR
│ │ │ │ │ -\fB--to="2026-10-21T21:15:19Z"\fR
│ │ │ │ │  End of the time window to select metrics.
│ │ │ │ │  .TP
│ │ │ │ │  \fB--tsdb-path=""\fR
│ │ │ │ │  Path to the folder where to store the TSDB blocks, if not set a new directory in $TEMP is created.
│ │ │ │ │  .SS
│ │ │ │ │  \fBremote-read dump --address=ADDRESS [<flags>]\fR
│ │ │ │ │  .PP
│ │ │ │ │ @@ -445,18 +445,18 @@
│ │ │ │ │  .TP
│ │ │ │ │  \fB--read-timeout=30s\fR
│ │ │ │ │  timeout for read requests
│ │ │ │ │  .TP
│ │ │ │ │  \fB--selector="up"\fR
│ │ │ │ │  PromQL selector to filter metrics on. To return all metrics '{__name__!=""}' can be used.
│ │ │ │ │  .TP
│ │ │ │ │ +\fB--from="2026-11-04T09:57:41Z"\fR
│ │ │ │ │ -\fB--from="2026-10-21T20:15:19Z"\fR
│ │ │ │ │  Start of the time window to select metrics.
│ │ │ │ │  .TP
│ │ │ │ │ +\fB--to="2026-11-04T10:57:41Z"\fR
│ │ │ │ │ -\fB--to="2026-10-21T21:15:19Z"\fR
│ │ │ │ │  End of the time window to select metrics.
│ │ │ │ │  .SS
│ │ │ │ │  \fBremote-read stats --address=ADDRESS [<flags>]\fR
│ │ │ │ │  .PP
│ │ │ │ │  Show statistic of remote read series.
│ │ │ │ │  .TP
│ │ │ │ │  \fB--address=ADDRESS\fR
│ │ │ │ │ @@ -473,18 +473,18 @@
│ │ │ │ │  .TP
│ │ │ │ │  \fB--read-timeout=30s\fR
│ │ │ │ │  timeout for read requests
│ │ │ │ │  .TP
│ │ │ │ │  \fB--selector="up"\fR
│ │ │ │ │  PromQL selector to filter metrics on. To return all metrics '{__name__!=""}' can be used.
│ │ │ │ │  .TP
│ │ │ │ │ +\fB--from="2026-11-04T09:57:41Z"\fR
│ │ │ │ │ -\fB--from="2026-10-21T20:15:19Z"\fR
│ │ │ │ │  Start of the time window to select metrics.
│ │ │ │ │  .TP
│ │ │ │ │ +\fB--to="2026-11-04T10:57:41Z"\fR
│ │ │ │ │ -\fB--to="2026-10-21T21:15:19Z"\fR
│ │ │ │ │  End of the time window to select metrics.
│ │ │ │ │  .SS
│ │ │ │ │  \fBacl generate-header --id=ID --rule=RULE\fR
│ │ │ │ │  .PP
│ │ │ │ │  Generate the header that needs to be passed to the datasource for setting ACLs.
│ │ │ │ │  .TP
│ │ │ │ │  \fB--id=ID\fR
│ │ │ │ ├── stat {}
│ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │
│ │ │ │ │ +  Size: 3774      	Blocks: 10         IO Block: 4096   regular file
│ │ │ │ │ -  Size: 3772      	Blocks: 10         IO Block: 4096   regular file
│ │ │ │ │  Device: 0,36	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │
│ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
### Notify maintainers

@videl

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583149
