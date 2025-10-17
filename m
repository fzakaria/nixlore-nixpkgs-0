From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Fri, 17 Oct 2025 12:34:22 +0000
Message-ID: <452306.c3415394954@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#issuecomment-3415394954
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps adding flang-rt could also be a commit of its own?

I've split the update into 4 commit, and removed the mlir part which seems to be uncessary.  But I noticed the earlier build - right after I removed the clang override - failed in building NixOS manual , not sure why.  It failed in the after-test, which looks like a g++ related issue to me.
```
error: Cannot build '/nix/store/hyp379b3gxd11q86mh14a5xamilv3bx9-patch-2.8.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/8gk3jg1qpy2hfywdnxa3rnvlipzhwmys-patch-2.8
       Last 25 log lines:
       > ============================================================================
       > # TOTAL: 49
       > # PASS:  46
       > # SKIP:  0
       > # XFAIL: 2
       > # FAIL:  1
       > # XPASS: 0
       > # ERROR: 0
       > ============================================================================
       > See tests/test-suite.log for debugging.
       > Some test(s) failed.  Please report this to bug-patch@gnu.org,
       > together with the test-suite.log file (gzipped) and your system
       > information.  Thanks.
       > ============================================================================
       > make[4]: *** [Makefile:1899: test-suite.log] Error 1
       > make[4]: Leaving directory '/build/patch-2.8/tests'
       > make[3]: *** [Makefile:2034: check-TESTS] Error 2
       > make[3]: Leaving directory '/build/patch-2.8/tests'
       > make[2]: *** [Makefile:2442: check-am] Error 2
       > make[2]: Leaving directory '/build/patch-2.8/tests'
       > make[1]: *** [Makefile:1803: check-recursive] Error 1
       > make[1]: Leaving directory '/build/patch-2.8'
       > make: *** [Makefile:2108: check] Error 2
       > /nix/store/fjlf47asryxp9spr5xsvh36p4yqinmfj-bootstrap-stage4-stdenv-linux/setup: line 1801: pop_var_context: head of shell_variables not a function context
       > /nix/store/fjlf47asryxp9spr5xsvh36p4yqinmfj-bootstrap-stage4-stdenv-linux/setup: line 1: pop_var_context: head of shell_variables not a function context
       For full logs, run:
         nix log /nix/store/hyp379b3gxd11q86mh14a5xamilv3bx9-patch-2.8.drv
error: Cannot build '/nix/store/g6ijbhw53k6ayvv3cr38hnkbm6m94r41-stdenv-linux.drv'.
```
