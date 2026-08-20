From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite: Apply Fedora patch to fix test/fts3corrupt4.test on big-endian, make test failures fatal again
Date: Thu, 20 Aug 2026 09:46:12 +0000
Message-ID: <554480.c5354226396@nixpkgs.nixlore.dev>
In-Reply-To: <554480@nixpkgs.nixlore.dev>
References: <554480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554480#issuecomment-5354226396
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR, on powerpc64-linux:

```
0 errors out of 991200 tests in 03:14:28 on  Linux 64-bit big-endian
SQLite 2026-06-26 20:14:12 d4c0e51e4aeb96955b99185ab9cde75c339e2c29c3f3f12428d3
checkPhase completed in 3 hours 14 minutes 32 seconds
```

---

Seems like the build doesn't actually get aborted if there are any test failures, because the test runner wasn't adjusting its exit code to communicate the failure to `make`…

```
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/ihb93dbr3ik4chp6ajx08k09iixg027p-bash-5.3p15/bin/bash VERBOSE=y test
/nix/store/imlbmi07nkfvhldah35vpaq40wqda0zs-tcl-8.6.16/bin/tclsh8.6 /build/sqlite-src-3530300/tool/srctree-check.tcl
gcc -g -o srcck1 /build/sqlite-src-3530300/tool/srcck1.c
./srcck1 sqlite3.c
/nix/store/imlbmi07nkfvhldah35vpaq40wqda0zs-tcl-8.6.16/bin/tclsh8.6 /build/sqlite-src-3530300/test/testrunner.tcl mdevtest 
built testset in 1356ms..
[...]
2 failures:
FAILED: All-O0 test/fts3corrupt4.test
FAILED: All-Debug test/fts3corrupt4.test
Test database is /build/sqlite-src-3530300/testrunner.db
Test log is /build/sqlite-src-3530300/testrunner.log
4 errors out of 991200 tests in 03:16:32 on  Linux 64-bit big-endian
SQLite 2026-06-26 20:14:12 d4c0e51e4aeb96955b99185ab9cde75c339e2c29c3f3f12428d3
checkPhase completed in 3 hours 16 minutes 36 seconds
Running phase: installPhase
```

Commit that should fix that: https://github.com/sqlite/sqlite/commit/4e4962f6b303688412746b54200ff5402c047aee

Do we want to apply that? I assume we would want the tests to either succeed with zero issues or actually fail the build?
