From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build on Darwin
Date: Fri, 15 May 2026 20:08:58 +0000
Message-ID: <515997.c4463140211@nixpkgs.nixlore.dev>
In-Reply-To: <515997@nixpkgs.nixlore.dev>
References: <515997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515997#issuecomment-4463140211
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DAE keeps hitting this test failure with coreutils on `x86_64-linux`?

```
       > ============================================================================
       > Testsuite summary for GNU coreutils 9.11
       > ============================================================================
       > # TOTAL: 733
       > # PASS:  536
       > # SKIP:  196
       > # XFAIL: 0
       > # FAIL:  1
       > # XPASS: 0
       > # ERROR: 0
       > ============================================================================
       > See ./tests/test-suite.log for debugging.
       > Some test(s) failed.  Please report this to bug-coreutils@gnu.org,
       > together with the test-suite.log file (gzipped) and your system
       > information.  Thanks.
       > ============================================================================
       > make[4]: *** [Makefile:24593: tests/test-suite.log] Error 1
       > make[4]: Leaving directory '/build/coreutils-9.11'
       > make[3]: *** [Makefile:24728: check-TESTS] Error 2
       > make[3]: Leaving directory '/build/coreutils-9.11'
       > make[2]: *** [Makefile:24980: check-am] Error 2
       > make[2]: Leaving directory '/build/coreutils-9.11'
       > make[1]: *** [Makefile:24479: check-recursive] Error 1
       > make[1]: Leaving directory '/build/coreutils-9.11'
       > make: *** [Makefile:24982: check] Error 2
       For full logs, run:
         nix log /nix/store/2k4gcis4jqcdb6z423alickghpk5rkqd-coreutils-9.11.drv
```

See:

```
FAIL: tests/split/line-bytes
============================

rm: cannot remove 'x??': No such file or directory
001012012301234012345012345601234567012345678012345678901234567890010120123012340123450123456012345670123456780123456789012345678900101201230123401234501234560123456701234567801234567890>
0120123012340123450123456012345670123456780123456789012345678900101201230123401234501234560123456701234567801234567890123456789FAIL tests/split/line-bytes.sh (exit status: 1)
```

(It's blocking the rebuild for this PR on x86_64-linux).
