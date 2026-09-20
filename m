From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsi686Linux.sqlite
Date: Sun, 20 Sep 2026 02:24:06 +0000
Message-ID: <565107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565107
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
$ git checkout 43da2fe0fddd5b4002873aaa7c3d3d70778ba472
$ nix-build -A pkgsi686Linux.sqlite --check
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
sqlite> buildPhase completed in 1 minutes 36 seconds
sqlite> Running phase: checkPhase
sqlite> check flags: SHELL=/nix/store/88349apfc2f9cby61yc5gsph0cc00hg6-bash-5.3p15/bin/bash VERBOSE=y test
sqlite> /nix/store/6sh6sm61x38mkr3ba6vcxxbg9ap5d8hg-tcl-8.6.16/bin/tclsh8.6 /build/sqlite-src-3530300/tool/srctree-check.tcl
sqlite> gcc -g -o srcck1 /build/sqlite-src-3530300/tool/srcck1.c
sqlite> ./srcck1 sqlite3.c
sqlite> /nix/store/6sh6sm61x38mkr3ba6vcxxbg9ap5d8hg-tcl-8.6.16/bin/tclsh8.6 /build/sqlite-src-3530300/test/testrunner.tcl mdevtest
sqlite> splitting work across 20 cores
sqlite> built testset in 113ms..
sqlite> FAILED: All-O0 test/quota2.test (17)
sqlite> FAILED: All-O0 test/zipfile.test (7)
sqlite> FAILED: All-O0 ext/rbu/rbupass.test (13)
sqlite> FAILED: All-O0 test/pager1.test (1)
sqlite> FAILED: All-O0 test/shell8.test (7)
sqlite> FAILED: All-Debug ext/recover/recovercorrupt3.test (19)
sqlite> FAILED: All-Debug test/quota2.test (19)
sqlite> FAILED: All-Debug test/zipfile.test (9)
sqlite> FAILED: All-Debug ext/rbu/rbupass.test (19)
sqlite> FAILED: All-Debug test/misc1.test (11)
sqlite> FAILED: All-Debug test/pager1.test (11)
sqlite> FAILED: All-Debug test/shell8.test (5)
sqlite> 01:55 bld(10/10) fuzz(54/54) tcl(2472/2472) f12 ETC 00:00
sqlite> 12 failures:
sqlite> FAILED: All-O0 test/quota2.test
sqlite> FAILED: All-O0 test/zipfile.test
sqlite> FAILED: All-O0 ext/rbu/rbupass.test
sqlite> FAILED: All-O0 test/pager1.test
sqlite> FAILED: All-O0 test/shell8.test
sqlite> FAILED: All-Debug ext/recover/recovercorrupt3.test
sqlite> FAILED: All-Debug test/quota2.test
sqlite> FAILED: All-Debug test/zipfile.test
sqlite> FAILED: All-Debug ext/rbu/rbupass.test
sqlite> FAILED: All-Debug test/misc1.test
sqlite> FAILED: All-Debug test/pager1.test
sqlite> FAILED: All-Debug test/shell8.test
sqlite> Test database is /build/sqlite-src-3530300/testrunner.db
sqlite> Test log is /build/sqlite-src-3530300/testrunner.log
sqlite> 30 errors out of 988091 tests in 01:55 on  Linux 32-bit
sqlite> SQLite 2026-06-26 20:14:12 d4c0e51e4aeb96955b99185ab9cde75c339e2c29c3f3f12428d3
sqlite> make: *** [/build/sqlite-src-3530300/main.mk:1847: devtest] Error 1
error: builder for '/nix/store/079h0r2l0374zia40aasdkfzjx2z823z-sqlite-3.53.3.drv' failed with exit code 2;
```

### Additional context

cache.nixos.org is serving a pre-built pkgsi686Linux.sqlite, so this is probably not observed for most users (hence `--check`). pkgsi686Linux.sqlite is brought into my x86_64-linux system via the `steam` package.

non-i686 sqlite (i.e. `nix-build -A sqlite --check`) rebuilds fine.

### System metadata

NIX_PATH=nixpkgs=. nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.3, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/colin/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/etc/profiles/per-user/colin/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9jpsvqldlikjsyx0rwdrk1yhflvz26pr-lix-2.95.2/share`
 - nixpkgs: `/mnt/persist/plaintext/home/colin/ref/repos/NixOS/nixpkgs/master`

### Notify maintainers

@np @balsoft @andir @pyrox0 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/565107
