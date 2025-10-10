From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: 20230101 -> 20251009
Date: Fri, 10 Oct 2025 20:51:12 +0000
Message-ID: <450770.c3392278923@nixpkgs.nixlore.dev>
In-Reply-To: <450770@nixpkgs.nixlore.dev>
References: <450770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450770#issuecomment-3392278923
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the dependencies cannot build on my machine so I cannot test it, but diff looks fine.

Error log
```
error: Cannot build '/nix/store/xqwcgpzwdlnjklw2ymg0nz4jckiky77d-python3.13-pytest-xdist-3.8.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3pzaib4bvf7xnz0q7r7wg3h25336ga5i-python3.13-pytest-xdist-3.8.0-dist
         /nix/store/r4xgzs2l89gqix0vl2zii6iqir2xnkrx-python3.13-pytest-xdist-3.8.0
       Last 25 log lines:
       > test_b.py::test[17]
       > [gw0] [ 93%] PASSED test_b.py::test[17]
       > test_b.py::test[18]
       > [gw0] [ 96%] PASSED test_b.py::test[18]
       > test_b.py::test[19]
       > [gw0] [100%] PASSED test_b.py::test[19]
       >
       > ============================== 30 passed in 1.52s ==============================
       > =========================== short test summary info ============================
       > SKIPPED [1] testing/acceptance_test.py:805: pytest 8.4.2 does not have the pytest_warning_captured hook.
       > SKIPPED [3] ../../nix/store/pfnkz54bmx0b7i8bkjypr749200vxiqi-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/pytester.py:1522: could not import 'pexpect': No module named 'pexpect'
       > SKIPPED [1] testing/test_plugin.py:116: could not import 'psutil': No module named 'psutil'
       > SKIPPED [1] testing/test_workermanage.py:357: no 'gspecs' option found
       > XFAIL testing/acceptance_test.py::test_terminate_on_hangingnode
       > XFAIL testing/acceptance_test.py::test_session_hooks - [NOTRUN] works if run outside test suite
       > XFAIL testing/acceptance_test.py::TestDistEach::test_simple_diffoutput - [NOTRUN] other python versions might not have pytest installed
       > XFAIL testing/acceptance_test.py::TestNodeFailure::test_each_multiple - #20: xdist race condition on node restart
       > XFAIL testing/test_dsession.py::test_pytest_issue419 - duplicate test ids not supported yet
       > XFAIL testing/test_dsession.py::TestDistReporter::test_rsync_printing
       > XFAIL testing/test_remote.py::TestWorkerInteractor::test_happy_run_events_converted - implement a simple test for event production
       > XFAIL testing/test_looponfail.py::TestLooponFailing::test_looponfail_removed_test - broken by pytest 3.1+
       > XFAIL testing/test_workermanage.py::TestNodeManager::test_rsync_roots_no_roots - [NOTRUN]
       > XFAIL testing/test_workermanage.py::test_unserialize_warning_msg[Nested] - Nested warning classes are not supported.
       > FAILED testing/acceptance_test.py::TestLoadScope::test_workqueue_ordered_by_input - AssertionError: assert {'gw1': 10} == {'gw0': 10}
       > ============ 1 failed, 185 passed, 6 skipped, 10 xfailed in 13.04s =============
       For full logs, run:
         nix log /nix/store/xqwcgpzwdlnjklw2ymg0nz4jckiky77d-python3.13-pytest-xdist-3.8.0.drv
error: Cannot build '/nix/store/z3vzbz044v9aljpm25719ri0f613pykq-python3.13-sphinx-8.2.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f7aaq9i3fnjayhpfy5kvxn48bpss1x24-python3.13-sphinx-8.2.3
         /nix/store/h28parmcnj8fnh544wlpmsffn9hpavvw-python3.13-sphinx-8.2.3-dist
error: Cannot build '/nix/store/m2fhccgrp28g283i7gvr35kip1zs4m57-libtiff-4.7.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1rpqp4n8l7w5j505ps1l9ak4bq6qs1iv-libtiff-4.7.1-bin
         /nix/store/df9warwasgxa9syfnz8yqp689pv0akn4-libtiff-4.7.1-dev
         /nix/store/gf4zr884rxxk6r6qq4j6r7hlp9h2m0if-libtiff-4.7.1
         /nix/store/l0aafdq9nr0zcfkjnz4kx28n3fyr2ldx-libtiff-4.7.1-doc
         /nix/store/s5dzk3frs7wv2cf5bpms9bwq4m7l56ai-libtiff-4.7.1-dev_private
         /nix/store/z8q0979dqly3cncky3rnbmi542dd91nf-libtiff-4.7.1-man
error: Cannot build '/nix/store/45wb661mc5s2y7nany9crdvqhmcr4nva-fontforge-20251009.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zb7sgqrqm94b5p25wrvlj8yccp6xp9nj-fontforge-20251009
```
