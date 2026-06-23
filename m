From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [26.05] Build failure: perl5Packages.ModuleCPANTSAnalyse
Date: Tue, 23 Jun 2026 08:48:09 +0000
Message-ID: <534519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534519
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Build a package that depends on ModuleCPANTSAnalyse on latest nixos-26.05 (https://github.com/NixOS/nixpkgs/commit/34268251cf5547d39063f2c5ea9a196246f7f3a6)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/332150307

### Relevant log output

```console
error: Cannot build '/nix/store/f475j9wilansbkawm253y6wdcryv6md1-perl5.42.0-Module-CPANTS-Analyse-1.02.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/6x9nsc6p9xfnr4maqxj0ly9gkca75sl2-perl5.42.0-Module-CPANTS-Analyse-1.02-devdoc
         /nix/store/psllf1xfzsj36cwppbb4aj4pwba5ypfv-perl5.42.0-Module-CPANTS-Analyse-1.02
       Last 25 log lines:
       > PERL_DL_NONLAZY=1 "/nix/store/k7kxg101ikkm0cyf8jcqhg948vy542af-perl-5.42.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t t/*/*.t
       > t/00_load.t .............. ok
       > t/05_testdir.t ........... ok
       > t/05_testfile.t .......... ok
       > t/analyse/manifest.t ..... 1/? Symlink 'Module-CPANTS-Analyse-Test-0.01/MANIFEST.lnk' has absolute target. Not extracting under SECURE EXTRACT MODE at /nix/store/95imz45jn64sg5b1dscz679iwinc10aa-perl5.42.0-Archive-Any-Lite-0.11/lib/perl5/site_perl/5.42.0/Archive/Any/Lite.pm line 130.
       >
       > #   Failed test 'symlinks not listed in MANIFEST is not ignored for a non-local distribution'
       > #   at t/analyse/manifest.t line 84.
       > # Looks like you failed 1 test of 14.
       > t/analyse/manifest.t ..... Dubious, test returned 1 (wstat 256, 0x100)
       > Failed 1/14 subtests
       > t/analyse/pod.t .......... ok
       > t/analyse/uses.t ......... ok
       > t/older_test_kwalitee.t .. ok
       > t/x_cpants.t ............. ok
       >
       > Test Summary Report
       > -------------------
       > t/analyse/manifest.t   (Wstat: 256 (exited 1) Tests: 14 Failed: 1)
       >   Failed test:  13
       >   Non-zero exit status: 1
       > Files=8, Tests=54,  1 wallclock secs ( 0.04 usr  0.01 sys +  1.18 cusr  0.41 csys =  1.64 CPU)
       > Result: FAIL
       > Failed 1/8 test programs. 1/54 subtests failed.
       > make: *** [Makefile:995: test_dynamic] Error 255
       For full logs, run:
         nix log /nix/store/f475j9wilansbkawm253y6wdcryv6md1-perl5.42.0-Module-CPANTS-Analyse-1.02.drv
```

### Additional context

Found while building gnucash.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.0, NixOS, 26.05 (Yarara), 26.05.20260618.e8210c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/s10d170b5syra7whp5plpm5sqh1n4qiy-source`

### Notify maintainers

@stigtsp @marcusramberg 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/534519
