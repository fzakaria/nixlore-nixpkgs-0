From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: perlPackage.ModuleBuildTiny (cross-compile)
Date: Mon, 13 Oct 2025 11:34:28 +0000
Message-ID: <451646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451646
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
nix-build -A pkgs.pkgsCross.aarch64-multiplatform.perlPackages.ModuleBuildTiny
```
cause following build failure
(this is transitive build error from `nixos-container` but isolated)


### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Building '/nix/store/53kj05gzc0kck4mn6zyz3gf9mjnxvkiq-perl5.40.0-Module-Build-Tiny-0.047-aarch64-unknown-linux-gnu.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/phqd42i541mqh88jz3ycaf95lfn6ir2c-Module-Build-Tiny-0.047.tar.gz
source root is Module-Build-Tiny-0.047
setting SOURCE_DATE_EPOCH to timestamp 1695916426 of file "Module-Build-Tiny-0.047/xt/author/pod-syntax.t"
Running phase: patchPhase
patching script interpreter paths in .
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching ./t/simple.t...
patching ./xt/author/pod-syntax.t...
no configure script, doing nothing
Running phase: buildPhase
syntax error at /nix/store/67w0mw367fljk19gnx8bc303iflnax7j-perl-aarch64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0/CPAN/Meta/Prereqs.pm line 172, near "= unless"
Execution of /nix/store/67w0mw367fljk19gnx8bc303iflnax7j-perl-aarch64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0/CPAN/Meta/Prereqs.pm aborted due to compilation errors.
Compilation failed in require at /nix/store/67w0mw367fljk19gnx8bc303iflnax7j-perl-aarch64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0/CPAN/Meta/Feature.pm line 8.
BEGIN failed--compilation aborted at /nix/store/67w0mw367fljk19gnx8bc303iflnax7j-perl-aarch64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0/CPAN/Meta/Feature.pm line 8.
Compilation failed in require at /nix/store/67w0mw367fljk19gnx8bc303iflnax7j-perl-aarch64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0/CPAN/Meta.pm line 57.
BEGIN failed--compilation aborted at /nix/store/67w0mw367fljk19gnx8bc303iflnax7j-perl-aarch64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0/CPAN/Meta.pm line 57.
Compilation failed in require at lib/Module/Build/Tiny.pm line 8.
BEGIN failed--compilation aborted at lib/Module/Build/Tiny.pm line 8.
Compilation failed in require at Build.PL line 3.
BEGIN failed--compilation aborted at Build.PL line 3.
```

### Additional context

_No response_

### System metadata

Reproduced on recent master c38074f6231cac066170603e15ce536af65951a2

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451646
