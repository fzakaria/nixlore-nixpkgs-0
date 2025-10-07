From: "Underknowledge" <Underknowledge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Tue, 07 Oct 2025 07:12:18 +0000
Message-ID: <434461.c3375507000@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#issuecomment-3375507000
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did let it build overnight - Not yet looked into the build error, but could be completely unrelated to your PR.
```
error: builder for '/nix/store/5dhbc0k1dhhziw23kfy09k5f9sin9s37-python3.13-anyio-4.9.0.drv' failed with exit code 1;
       last 25 log lines:
       >   | ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
       >   +-+---------------- 1 ----------------
       >     | Traceback (most recent call last):
       >     |   File "/build/source/tests/test_to_thread.py", line 84, in test_run_in_custom_limiter
       >     |     assert len(active_threads) == 3
       >     | AssertionError: assert 2 == 3
       >     |  +  where 2 = len({<WorkerThread(AnyIO worker thread, started 140737196074688)>, <WorkerThread(AnyIO worker thread, started 140737179637440)>})
       >     +------------------------------------
       > ------------------------------ Captured log call -------------------------------
       > WARNING  asyncio:_asyncio.py:2273 Executing <Task pending name='Task-414' coro=<TestRunner._run_tests_and_fixtures() running at /nix/store/f3xaxrfqbkb4kkn8f2fc754xsyfavzzs-python3.13-anyio-4.9.0/lib/python3.13/site-packages/anyio/_backends/_asyncio.py:2200> wait_for=<Future pending cb=[Task.task_wakeup()] created at /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/asyncio/tasks.py:713> created at /nix/store/f3xaxrfqbkb4kkn8f2fc754xsyfavzzs-python3.13-anyio-4.9.0/lib/python3.13/site-packages/anyio/_backends/_asyncio.py:2226> took 0.110 seconds
       > =========================== short test summary info ============================
       > SKIPPED [1] tests/test_fileio.py:192: Only makes sense on Windows
       > SKIPPED [4] tests/test_fileio.py:259: Could not find a suitable block device
       > SKIPPED [1] tests/test_fileio.py:150: Drive only makes sense on Windows
       > SKIPPED [1] tests/test_debugging.py:105: Generator based coroutines have been removed in Python 3.11
       > SKIPPED [4] tests/test_fileio.py:331: Path.copy() is only available on Python 3.14+
       > SKIPPED [4] tests/test_fileio.py:342: Path.copy() is only available on Python 3.14+
       > SKIPPED [4] tests/test_fileio.py:354: Path.copy() is only available on Python 3.14+
       > SKIPPED [4] tests/streams/test_tls.py:398: could not import 'truststore': No module named 'truststore'
       > SKIPPED [4] tests/test_fileio.py:366: Path.copy() is only available on Python 3.14+
       > SKIPPED [4] tests/test_fileio.py:452: os.lchmod() is not available
       > SKIPPED [3] tests/test_taskgroups.py:1157: Generator based coroutines have been removed in Python 3.11
       > SKIPPED [1] tests/test_taskgroups.py:1136: Generator based coroutines have been removed in Python 3.11
       > FAILED tests/test_to_thread.py::test_run_in_custom_limiter[asyncio+uvloop] - ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
       > ============ 1 failed, 1614 passed, 35 skipped, 8 xfailed in 41.60s ============
       For full logs, run:
         nix log /nix/store/5dhbc0k1dhhziw23kfy09k5f9sin9s37-python3.13-anyio-4.9.0.drv
error: 1 dependencies of derivation '/nix/store/av53qzsp65f49a80hx1pkrzds1nk6idm-python3.13-fastapi-0.115.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5q47548pgx6pzqap7l6vcmfhgvfiq9c5-python3.13-httpx-0.28.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3kchicyj7h52iajqfqb2a8c321y8fyga-python3.13-pytest-subprocess-1.5.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v0yvvj4gqmcfm00xf3nzf4whxfa6li9k-python3.13-starlette-0.46.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8yjrh6gsg2gw2my552fdwc9i56qv5as8-apache-airflow-3.0.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/37gbv1csgan194cns3mnnz7ddfrm62h8-marimo-airflow-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dqa1bfy9430x91ik4kc9yww301c2wkji-nix-shell-env.drv' failed to build
```edit:
nah - other package you did not touch
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/anyio/default.nix
