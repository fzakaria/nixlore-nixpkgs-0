From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build flake: gnupatch
Date: Thu, 28 May 2026 17:19:17 +0000
Message-ID: <525260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525260
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`gnupatch` checkPhase is flaky and fails on my machine about 10% of the time.

repro: `(set -e; for i in $(seq 1 50); do nix-build -A gnupatch --check ; done)`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
patch> =========================================
patch>    GNU patch 2.8: tests/test-suite.log
patch> =========================================
patch> # TOTAL: 49
patch> # PASS:  46
patch> # SKIP:  0
patch> # XFAIL: 2
patch> # FAIL:  1
patch> # XPASS: 0
patch> # ERROR: 0
patch> System information (uname -a): Linux 7.0.10 #1-NixOS SMP PREEMPT_DYNAMIC Sat May 23 11:09:44 UTC 2026 x86_64
patch> .. contents:: :depth: 2
patch> FAIL: bad-filenames
patch> ===================
patch> [27] emit_patch ../z | patch -f -p1 --dry-run || echo status: $? -- ok
patch> [31] emit_patch /absolute/path | patch -f -p0 --dry-run || echo status: $? -- ok
patch> [52] emit_patch $filename | (cd / && patch -f -p0 --dry-run) || echo status: $? -- ok
patch> [56] emit_patch a/../z | patch -f -p0 --dry-run || echo status: $? -- ok
patch> [70] emit_patch a/../z | patch -f -p1 --dry-run || echo status: $? -- ok
patch> [84] emit_patch ../z | patch -f -p0 --dry-run || echo status: $? -- ok
patch> [106] patch -f -p0 --dry-run < d.diff || echo status: $? -- ok
patch> [120] patch -f -p0 --dry-run < d.diff || echo status: $? -- ok
patch> [125] patch -f -p1 --dry-run < d.diff || echo status: $? -- ok
patch> [134]
patch>     emit_patch '"a\nb"' | patch   >patch.out 2>&1
patch>     status=$?
patch>     sed "$fixup" patch.out
patch>     echo status: $status
patch>    -- ok
patch> [134]
patch>     emit_patch 'foo' | patch 'a
patch> b'  >patch.out 2>&1
patch>     status=$?
patch>     sed "$fixup" patch.out
patch>     echo status: $status
patch>    -- ok
patch> [134]
patch>     emit_patch 'foo' | patch '-o' 'a
patch> b' >patch.out 2>&1
patch>     status=$?
patch>     sed "$fixup" patch.out
patch>     echo status: $status
patch>    -- FAILED
patch> --- expected
patch> +++ got
patch> @@ -1,3 +1,4 @@
patch> +cat: write error: Broken pipe
patch>  /build/patch-2.8/src/patch: **** Can't create file 'a
patch>  b' : Invalid byte sequence
patch>  status: 2
patch> [175] emit_patch_with_NUL | patch; echo status: $? -- ok
patch> [190] patch -f -p0 < d.diff || echo status: $? -- ok
patch> 14 tests (13 passed, 1 failed)
patch> FAIL bad-filenames (exit status: 1)
patch> XFAIL: context-format
patch> =====================
patch> [28] patch < ab.diff -- ok
patch> [46] patch < ab.diff -- ok
patch> [63] patch < ab.diff -- FAILED
patch> --- expected
patch> +++ got
patch> @@ -1 +1 @@
patch> -patching file a
patch> +/build/patch-2.8/src/patch: **** replacement text or line numbers mangled in hunk at line 4
patch> [67] echo `cat a` -- FAILED
patch> --- expected
patch> +++ got
patch> @@ -1 +1 @@
patch> -a a a a a a a a a a
patch> +a a a a a b a a a a a
patch> [80] patch < ba.diff -- ok
patch> [84] echo `cat a` -- FAILED
patch> --- expected
patch> +++ got
patch> @@ -1 +1 @@
patch> -a a a a a b a a a a a
patch> +a a a a a b b a a a a a
patch> [99] patch < ab.diff -- FAILED
patch> --- expected
patch> +++ got
patch> @@ -1 +1 @@
patch> -patching file a
patch> +/build/patch-2.8/src/patch: **** replacement text or line numbers mangled in hunk at line 4
patch> [103] echo `cat a` -- FAILED
patch> --- expected
patch> +++ got
patch> @@ -1 +1 @@
patch> -a a a a a a a a a a
patch> +a a a a a a a a a a b
patch> [116] patch < ba.diff -- ok
patch> [120] echo `cat a` -- FAILED
patch> --- expected
patch> +++ got
patch> @@ -1 +1 @@
patch> -a a a a a a a a a a b
patch> +a a a a a a a a a a b b
patch> 10 tests (4 passed, 6 failed)
patch> XFAIL context-format (exit status: 1)
patch> XFAIL: dash-o-append
patch> ====================
patch> [35] patch -o a.new a < a.diff -- FAILED
patch> --- expected
patch> +++ got
patch> @@ -1,2 +1,4 @@
patch>  patching file a.new (read from a)
patch>  patching file a.new (read from a)
patch> +Hunk #1 FAILED at 1.
patch> +1 out of 1 hunk FAILED -- saving rejects to file a.new.rej
patch> [40] cat a.new -- FAILED
patch> --- expected
patch> +++ got
patch> @@ -1,2 +1,2 @@
patch>  two
patch> -three
patch> +one
patch> 2 tests (0 passed, 2 failed)
patch> XFAIL dash-o-append (exit status: 1)
patch> ============================================================================
patch> Testsuite summary for GNU patch 2.8
patch> ============================================================================
patch> # TOTAL: 49
patch> # PASS:  46
patch> # SKIP:  0
patch> # XFAIL: 2
patch> # FAIL:  1
patch> # XPASS: 0
patch> # ERROR: 0
patch> ============================================================================
patch> See tests/test-suite.log for debugging.
patch> Some test(s) failed.  Please report this to bug-patch@gnu.org,
patch> together with the test-suite.log file (gzipped) and your system
patch> information.  Thanks.
patch> ============================================================================
patch> make[4]: *** [Makefile:1899: test-suite.log] Error 1
patch> make[4]: Leaving directory '/build/patch-2.8/tests'
patch> make[3]: *** [Makefile:2034: check-TESTS] Error 2
patch> make[3]: Leaving directory '/build/patch-2.8/tests'
patch> make[2]: *** [Makefile:2442: check-am] Error 2
patch> make[2]: Leaving directory '/build/patch-2.8/tests'
patch> make[1]: *** [Makefile:1803: check-recursive] Error 1
patch> make[1]: Leaving directory '/build/patch-2.8'
patch> make: *** [Makefile:2108: check] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/colin/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/etc/profiles/per-user/colin/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w9ddbf56sr28xmyshh83q9d6gwrqrjw3-lix-2.95.2/share`
 - nixpkgs: `/mnt/persist/plaintext/home/colin/dev/3rd/nixpkgs`

### Notify maintainers

@mdaniels5757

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
GitHub: https://github.com/NixOS/nixpkgs/issues/525260
