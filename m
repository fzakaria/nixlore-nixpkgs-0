From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: perl5Packages.ForksSuper
Date: Fri, 23 Oct 2026 17:23:39 +0000
Message-ID: <577957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577957
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

133964a8647bbec58e9e3dc07e82b1bc8a9a3145

### Introduction

Building **perl5Packages.ForksSuper** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A perl5Packages.ForksSuper && nix-build '<nixpkgs>' -A perl5Packages.ForksSuper --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#perl5Packages.ForksSuper && nix build nixpkgs#perl5Packages.ForksSuper --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A perl5Packages.ForksSuper)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#perl5Packages.ForksSuper)
```
### Diffoscope log
```console
--- /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97
+++ /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97.check
│   --- /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97/lib
├── +++ /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97.check/lib
│ │   --- /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97/lib/perl5
│ ├── +++ /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97.check/lib/perl5
│ │ │   --- /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97/lib/perl5/site_perl
│ │ ├── +++ /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97.check/lib/perl5/site_perl
│ │ │ │   --- /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97/lib/perl5/site_perl/5.42.3
│ │ │ ├── +++ /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97.check/lib/perl5/site_perl/5.42.3
│ │ │ │ │   --- /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97/lib/perl5/site_perl/5.42.3/Forks
│ │ │ │ ├── +++ /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97.check/lib/perl5/site_perl/5.42.3/Forks
│ │ │ │ │ │   --- /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97/lib/perl5/site_perl/5.42.3/Forks/Super
│ │ │ │ │ ├── +++ /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97.check/lib/perl5/site_perl/5.42.3/Forks/Super
│ │ │ │ │ │ │   --- /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97/lib/perl5/site_perl/5.42.3/Forks/Super/SysInfo.pm
│ │ │ │ │ │ ├── +++ /nix/store/nacilpqk11iipw7w2x67h49adx2jvic7-perl5.42.3-Forks-Super-0.97.check/lib/perl5/site_perl/5.42.3/Forks/Super/SysInfo.pm
│ │ │ │ │ │ │ @@ -59,15 +59,15 @@
│ │ │ │ │ │ │  
│ │ │ │ │ │ │  our $REAPED_WAITPID_STATUS = -1;
│ │ │ │ │ │ │  
│ │ │ │ │ │ │  our $IGNORE_WAITPID_RESULT = -1;
│ │ │ │ │ │ │  
│ │ │ │ │ │ │  our $IGNORE_WAITPID_STATUS = -1;
│ │ │ │ │ │ │  
│ │ │ │ │ │ │ -our $NUM_PROCESSORS = 96;
│ │ │ │ │ │ │ +our $NUM_PROCESSORS = 12;
│ │ │ │ │ │ │  
│ │ │ │ │ │ │  our @SYNC_IMPLS = qw(IPCSemaphore Semaphlock);
│ │ │ │ │ │ │  
│ │ │ │ │ │ │  # indicates if we can safely run remote tests (t/49*.t)
│ │ │ │ │ │ │  our $TEST_SSH_TEMPLATE = q~0~;
│ │ │ │ │ │ │  
│ │ │ │ │ │ │  our %CONFIG = (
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
GitHub: https://github.com/NixOS/nixpkgs/issues/577957
