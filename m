From: "zwang20" <zwang20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `i686-linux.dovecot`
Date: Sat, 20 Jun 2026 11:14:13 +0000
Message-ID: <533586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533586
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```bash
nix build nixpkgs#legacyPackages.i686-linux.dovecot
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
utc_mktime(0) ........................................................ : ok
utc_mktime(1) ........................................................ : ok
utc_mktime(2) ........................................................ : ok
utc_mktime(3) ........................................................ : ok
utc_mktime(4) ........................................................ : ok
utc_mktime(5) ........................................................ : ok
utc_mktime(6) ........................................................ : ok
utc_mktime(7) ........................................................ : ok
utc_mktime(8) ........................................................ : ok
utc_mktime(9) ........................................................ : ok
utc_mktime(10) ....................................................... : ok
utc_mktime(11) ....................................................... : ok
utc_mktime(12) ....................................................... : ok
version_is_valid ..................................................... : ok
version_cmp .......................................................... : ok
wildcard_match() ..................................................... : ok
wildcard_str_escape() ................................................ : ok
test-common.c:301: Assert failed: suppress == TRUE
Panic: file buffer.c: line 269: memory allocation overflow: 4294967295 * 4
Error: Raw backtrace: test-lib(backtrace_append+0x44) [0x565ccdf4] -> test-lib(backtrace_get+0x28) [0x565ccf38] -> test-lib(+0x86a19) [0x565dba19] -> test-lib(+0x86a66) [0x565dba66] -> test-lib(+0x7453b) [0x565c953b] -> test-lib(+0x1ff1c) [0x56574f1c] -> test-lib(+0x7a9a3) [0x565cf9a3] -> test-lib(fatal_array+0xbb) [0x5657eb5b] -> test-lib(+0x74d29) [0x565c9d29] -> test-lib(test_run_named_with_fatals+0x97) [0x565ca337] -> test-lib(main+0x76) [0x5657ceb6] -> libc.so.6(+0x26f21) [0xf7d9cf21] -> libc.so.6(__libc_start_main+0x88) [0xf7d9cff8] -> test-lib(_start+0x27) [0x5657cff7]
FAIL test-lib (exit status: 134)

============================================================================
Testsuite summary for Dovecot 2.4.4
============================================================================
# TOTAL: 2
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See src/lib/test-suite.log for debugging.
Some test(s) failed.  Please report this to dovecot@dovecot.org,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[5]: *** [Makefile:3366: test-suite.log] Error 1
make[5]: Leaving directory '/build/source/src/lib'
make[4]: *** [Makefile:3501: check-TESTS] Error 2
make[4]: Leaving directory '/build/source/src/lib'
make[3]: *** [Makefile:3580: check-am] Error 2
make[3]: Leaving directory '/build/source/src/lib'
make[2]: *** [Makefile:3582: check] Error 2
make[2]: Leaving directory '/build/source/src/lib'
make[1]: *** [Makefile:616: check-recursive] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:747: check-recursive] Error 1
```

### Additional context

[k2n73h9pa6akmxa1p8r7h8ppmcvgph6j-dovecot-2.4.4.drv](https://github.com/user-attachments/files/29160003/k2n73h9pa6akmxa1p8r7h8ppmcvgph6j-dovecot-2.4.4.log)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260610.9ae611a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/gw7fxaw8z5szcqlzyzcnrshzi60zj664-source`

### Notify maintainers

@dasJ @fpletz @helsinki-Jo @Jappie3 @Prince213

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
GitHub: https://github.com/NixOS/nixpkgs/issues/533586
