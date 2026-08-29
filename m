From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Build_failure:_`perlPackages.AlienBuild`_(when_cross_compiling_?= =?utf-8?q?`x86=5F64`_=E2=86=92_`aarch64`)?=
Date: Sat, 29 Aug 2026 18:54:22 +0000
Message-ID: <557784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557784
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Create a file named `cross-compiled-alien-build.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      # This is the tip of nixos-unstable at the moment.
      nixpkgsCommit = "4b2eb49721ef6c36b65bd175546f60823142af18";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "0919iv5p0rn7in90z7rs73479rdv1fwqfxbfaldrk9wmy7y84afr";
      };
      pkgs = import nixpkgsDirectory {
        localSystem.config = "x86_64-unknown-linux-gnu";
        crossSystem.config = "aarch64-unknown-linux-gnu";
      };
    in
    pkgs.perlPackages.AlienBuild
    ```
1. Attempt to build that Nix expression by running the following command:

    ```bash
    nix-build <path to cross-compiled-alien-build.nix>
    ```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
this derivation will be built:
  /nix/store/9c91xsh84qf29zijadb58xkvnzvi1vk9-perl5.42.0-Alien-Build-2.80-aarch64-unknown-linux-gnu.drv
building '/nix/store/9c91xsh84qf29zijadb58xkvnzvi1vk9-perl5.42.0-Alien-Build-2.80-aarch64-unknown-linux-gnu.drv' on 'ssh://jayman@Jason-Lemur-Pro'...
copying 0 paths...
Running phase: unpackPhase
unpacking source archive /nix/store/q9pqz66v0hd2i6s3kr8iy1k7w744bp32-Alien-Build-2.80.tar.gz
source root is Alien-Build-2.80
setting SOURCE_DATE_EPOCH to timestamp 1683844318 of file "Alien-Build-2.80/xt/release/fixme.t"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching ./t/bin/ftpd...
patching ./t/bin/httpd...
patching ./corpus/dist/foo-1.00/configure...
patching ./corpus/lib/auto/share/dist/Alien-libfoo2/bin/foo-config...
patching ./maint/cip-before-install...
patching ./maint/cip-after-install...
patching ./maint/cip-test-plugins...
patching ./maint/update-cmake-libpalindrome...
Attempt to call undefined import method with arguments ("can_run") via package "IPC::Cmd" (Perhaps you forgot to load the package?) at /nix/store/ay0fxjk789j82hf57h8lmkv4acin9w04-perl-aarch64-unknown-linux-gnu-5.42.0/lib/perl5/5.42.0/ExtUtils/CBuilder/Base.pm line 9.
Attempt to call undefined import method with arguments ("tempfile") via package "File::Temp" (Perhaps you forgot to load the package?) at /nix/store/ay0fxjk789j82hf57h8lmkv4acin9w04-perl-aarch64-unknown-linux-gnu-5.42.0/lib/perl5/5.42.0/ExtUtils/CBuilder/Base.pm line 10.
Attempt to call undefined import method with arguments ("tempdir") via package "File::Temp" (Perhaps you forgot to load the package?) at ./inc/probebad.pl line 5.
Configuration unsupported
Unable to create a temp directory using File::Temp.  This is used
extensively by the test suite.  You may want to check if the dir
/build is full or has other problems
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
error: build of '/nix/store/9c91xsh84qf29zijadb58xkvnzvi1vk9-perl5.42.0-Alien-Build-2.80-aarch64-unknown-linux-gnu.drv' on 'ssh://jayman@Jason-Lemur-Pro' failed: builder for '/nix/store/9c91xsh84qf29zijadb58xkvnzvi1vk9-perl5.42.0-Alien-Build-2.80-aarch64-unknown-linux-gnu.drv' failed to produce output path for output 'devdoc' at "/nix/store/9c91xsh84qf29zijadb58xkvnzvi1vk9-perl5.42.0-Alien-Build-2.80-aarch64-unknown-linux-gnu.drv.chroot/root/nix/store/41fynzpihkycgpnjchjv4zw5kqazc9lg-perl5.42.0-Alien-Build-2.80-aarch64-unknown-linux-gnu-devdoc"
error: Cannot build '/nix/store/9c91xsh84qf29zijadb58xkvnzvi1vk9-perl5.42.0-Alien-Build-2.80-aarch64-unknown-linux-gnu.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/41fynzpihkycgpnjchjv4zw5kqazc9lg-perl5.42.0-Alien-Build-2.80-aarch64-unknown-linux-gnu-devdoc
         /nix/store/j50p6cpcakvhj6l3cc62hfz7865yb4m5-perl5.42.0-Alien-Build-2.80-aarch64-unknown-linux-gnu
       Last 25 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > patching ./t/bin/ftpd...
       > patching ./t/bin/httpd...
       > patching ./corpus/dist/foo-1.00/configure...
       > patching ./corpus/lib/auto/share/dist/Alien-libfoo2/bin/foo-config...
       > patching ./maint/cip-before-install...
       > patching ./maint/cip-after-install...
       > patching ./maint/cip-test-plugins...
       > patching ./maint/update-cmake-libpalindrome...
       > Attempt to call undefined import method with arguments ("can_run") via package "IPC::Cmd" (Perhaps you forgot to load the package?) at /nix/store/ay0fxjk789j82hf57h8lmkv4acin9w04-perl-aarch64-unknown-linux-gnu-5.42.0/lib/perl5/5.42.0/ExtUtils/CBuilder/Base.pm line 9.
       > Attempt to call undefined import method with arguments ("tempfile") via package "File::Temp" (Perhaps you forgot to load the package?) at /nix/store/ay0fxjk789j82hf57h8lmkv4acin9w04-perl-aarch64-unknown-linux-gnu-5.42.0/lib/perl5/5.42.0/ExtUtils/CBuilder/Base.pm line 10.
       > Attempt to call undefined import method with arguments ("tempdir") via package "File::Temp" (Perhaps you forgot to load the package?) at ./inc/probebad.pl line 5.
       > Configuration unsupported
       > Unable to create a temp directory using File::Temp.  This is used
       > extensively by the test suite.  You may want to check if the dir
       > /build is full or has other problems
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > no Makefile or custom installPhase, doing nothing
       > Running phase: fixupPhase
       For full logs, run:
         nix-store -l /nix/store/9c91xsh84qf29zijadb58xkvnzvi1vk9-perl5.42.0-Alien-Build-2.80-aarch64-unknown-linux-gnu.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.05 (Yarara), 26.05.20260812.9f78f44`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `not found`

### Notify maintainers

This package has no maintainers.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557784
