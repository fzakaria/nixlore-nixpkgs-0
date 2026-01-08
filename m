From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2025.09.2+418 -> 2026.01.0+392
Date: Thu, 08 Jan 2026 12:20:12 +0000
Message-ID: <477606.c3723621879@nixpkgs.nixlore.dev>
In-Reply-To: <477606@nixpkgs.nixlore.dev>
References: <477606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477606#issuecomment-3723621879
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A dependency, `python313Packages.uvloop` fails to build:

```
error: Cannot build '/nix/store/d57kas464ywngqd47fqjgm16ri8r2nad-python3.13-uvloop-0.22.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/b5vwqpgplv9c49j13srw40snqx86xzdp-python3.13-uvloop-0.22.0
         /nix/store/biyc2dfc3f4yf83chmncjlypdbd3acv7-python3.13-uvloop-0.22.0-dist
       Last 25 log lines:
       > tests/test_unix.py ..............s.s.................
       >
       > =================================== FAILURES ===================================
       > ________________ TestAsyncio_AIO_Process.test_cancel_post_init _________________
       > Traceback (most recent call last):
       >   File "/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/unittest/case.py", line 58, in testPartExecutor
       >     yield
       >   File "/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/unittest/case.py", line 654, in run
       >     self._callTearDown()
       >     ~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/unittest/case.py", line 611, in _callTearDown
       >     self.tearDown()
       >     ~~~~~~~~~~~~~^^
       >   File "/nix/store/b5vwqpgplv9c49j13srw40snqx86xzdp-python3.13-uvloop-0.22.0/lib/python3.13/site-packages/uvloop/_testbase.py", line 327, in tearDown
       >     super().tearDown()
       >     ~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/b5vwqpgplv9c49j13srw40snqx86xzdp-python3.13-uvloop-0.22.0/lib/python3.13/site-packages/uvloop/_testbase.py", line 106, in tearDown
       >     self.fail('unexpected calls to loop.call_exception_handler()')
       >     ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/unittest/case.py", line 732, in fail
       >     raise self.failureException(msg)
       > AssertionError: unexpected calls to loop.call_exception_handler()
       > =========================== short test summary info ============================
       > FAILED tests/test_process.py::TestAsyncio_AIO_Process::test_cancel_post_init - AssertionError: unexpected calls to loop.call_exception_handler()
       > ====== 1 failed, 405 passed, 39 skipped, 8 deselected in 98.98s (0:01:38) ======
```

but it builds successfully from master. Maybe you need to rebase?
