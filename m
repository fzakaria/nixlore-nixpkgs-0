From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix arrow-azurefs-test
Date: Thu, 18 Dec 2025 20:19:14 +0000
Message-ID: <472089.c3672077315@nixpkgs.nixlore.dev>
In-Reply-To: <472089@nixpkgs.nixlore.dev>
References: <472089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472089#issuecomment-3672077315
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472089 --package arrow-cpp`
Commit: `cecb1a945d465490fec92d76a2ff5fcddaa014b1`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- arrow-cpp

---

Just to show that it indeed builds.
ofborg somehow failed on `uvloop` test:
https://logs.ofborg.org/?key=nixos/nixpkgs.472089&attempt_id=2c8c0bd3-577a-43b9-b8ab-baa6ae087342

---

And failed on `uvloop` test again:
https://logs.ofborg.org/?attempt_id=92d14071-bafc-4aae-ae7e-45261878d003&key=nixos%2Fnixpkgs.472089

  log```text
FAILED tests/test_process.py::TestAsyncio_AIO_Process::test_cancel_post_init - AssertionError: unexpected calls to loop.call_exception_handler()
= 1 failed, 414 passed, 32 skipped, 6 deselected, 3 warnings in 88.02s (0:01:28) =
error: Cannot build '/nix/store/3n585ynwgmgmgysmsrrxbiv3r2d93bps-python3.13-uvloop-0.22.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bl8hl9j4jmkrg03dj68yrsgirdvjr3wg-python3.13-uvloop-0.22.0
         /nix/store/cymnz7v8l4khb7cbzjv0kacf86by422h-python3.13-uvloop-0.22.0-dist
       Last 25 log lines:
       >     self._callTearDown()
       >     ~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/unittest/case.py", line 611, in _callTearDown
       >     self.tearDown()
       >     ~~~~~~~~~~~~~^^
       >   File "/nix/store/bl8hl9j4jmkrg03dj68yrsgirdvjr3wg-python3.13-uvloop-0.22.0/lib/python3.13/site-packages/uvloop/_testbase.py", line 327, in tearDown
       >     super().tearDown()
       >     ~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/bl8hl9j4jmkrg03dj68yrsgirdvjr3wg-python3.13-uvloop-0.22.0/lib/python3.13/site-packages/uvloop/_testbase.py", line 106, in tearDown
       >     self.fail('unexpected calls to loop.call_exception_handler()')
       >     ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/unittest/case.py", line 732, in fail
       >     raise self.failureException(msg)
       > AssertionError: unexpected calls to loop.call_exception_handler()
       > =============================== warnings summary ===============================
       > tests/test_executors.py::TestUVExecutors::test_executors_process_pool_01
       > tests/test_executors.py::TestAIOExecutors::test_executors_process_pool_01
       > tests/test_regr1.py::TestIssue39Regr::test_issue39_regression
       >   /nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=256) is multi-threaded, use of fork() may lead to deadlocks in the child.
       >     self.pid = os.fork()
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_process.py::TestAsyncio_AIO_Process::test_cancel_post_init - AssertionError: unexpected calls to loop.call_exception_handler()
       > = 1 failed, 414 passed, 32 skipped, 6 deselected, 3 warnings in 88.02s (0:01:28) =
       For full logs, run:
         nix log /nix/store/3n585ynwgmgmgysmsrrxbiv3r2d93bps-python3.13-uvloop-0.22.0.drv
```
