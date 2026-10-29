From: "verement" <verement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.musl64.sqlite
Date: Thu, 29 Oct 2026 18:27:29 +0000
Message-ID: <580629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580629
X-GitHub-Login: verement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

```sh
nix-build 'channel:nixos-26.05' -A pkgsCross.musl64.sqlite
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/hc49zakwkkyp9zlyl80b71jhxkpn4hsx-bash-5.3p9/bin/bash TSTRNNR_OPTS=\~fuzzcheck-%san test
/nix/store/m2h53s7x8iqk6i732caa0vmfaz0vgl8v-tcl-8.6.16/bin/tclsh /build/sqlite-src-3530300/tool/srctree-check.tcl
gcc -g -o srcck1 /build/sqlite-src-3530300/tool/srcck1.c
./srcck1 sqlite3.c
/nix/store/m2h53s7x8iqk6i732caa0vmfaz0vgl8v-tcl-8.6.16/bin/tclsh /build/sqlite-src-3530300/test/testrunner.tcl mdevtest ~fuzzcheck-%san
splitting work across 12 cores
built testset in 552ms..
FAILED: Build All-O0 (testfixture) (1)                                         
FAILED: Build All-Debug (testfixture) (4)                                      
01:13 bld(6/8) f2 fuzz(18/18) tcl(0/2472) ETC 00:01                            
2 failures:
FAILED: Build All-O0 (testfixture)
FAILED: Build All-Debug (testfixture)
2446 jobs skipped due to prior failures
Test database is /build/sqlite-src-3530300/testrunner.db
Test log is /build/sqlite-src-3530300/testrunner.log
2 errors out of 92790 tests in 01:13 
make: *** [/build/sqlite-src-3530300/main.mk:1851: devtest] Error 1
```

### Additional context

This build started failing as of commit 782b6624423fd4afb3c1b10c5f123f4b55745e64, suggesting a previously unnoticed test failure.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.05 (Yarara), 26.05.12297.cd4ea8d57de1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/dbv56m0sg5yb26pakpwcqq7z33g0l831-nixos-26.05/nixos`


### Notify maintainers

@np @balsoft @andir @leona-ya @pyrox0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/580629
