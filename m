From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] angr-management: 9.2.154 -> 10.0.4
Date: Fri, 02 Oct 2026 21:54:19 +0000
Message-ID: <554851.c5962084595@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851#issuecomment-5962084595
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not just you, I'm getting even worse on current nixpkgs master (e74bd28cce3c3db6ad377353aefa314abcc60977):

```
       > SKIPPED [8] tests/test_fileio.py:259: Path.from_uri() is only available on Python 3.13+
       > SKIPPED [1] tests/test_fileio.py:608: Path.full_match() is only available on Python 3.13+
       > SKIPPED [4] tests/test_fileio.py:640: os.lchmod() is not available
       > SKIPPED [8] tests/test_fileio.py:502: Path.glob() recurse_symlinks parameter is only available on Python 3.13+
       > SKIPPED [8] tests/test_fileio.py:571: Path.rglob() recurse_symlinks parameter is only available on Python 3.13+
       > SKIPPED [4] tests/streams/test_tls.py:471: could not import 'truststore': No module named 'truststore'
       > SKIPPED [4] tests/test_from_thread.py:745: This test is known to hang often on CI
       > SKIPPED [1] tests/test_subprocesses.py:371: the 'umask' argument is not supported by uvloop yet
       > SKIPPED [1] tests/test_subprocesses.py:371: the 'user' argument is not supported by uvloop yet
       > SKIPPED [1] tests/test_subprocesses.py:371: the 'group' argument is not supported by uvloop yet
       > SKIPPED [3] tests/test_taskgroups.py:1336: Generator based coroutines have been removed in Python 3.11
       > SKIPPED [1] tests/test_taskgroups.py:1315: Generator based coroutines have been removed in Python 3.11
       > SKIPPED [6] tests/test_taskgroups.py:2074: Requires Python 3.14
       > SKIPPED [4] tests/test_to_interpreter.py:27: requires Python 3.13+
       > SKIPPED [4] tests/test_to_interpreter.py:42: requires Python 3.13+
       > SKIPPED [4] tests/test_to_interpreter.py:48: requires Python 3.13+
       > FAILED tests/streams/test_tls.py::test_tls_connectable[asyncio+uvloop] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
       > FAILED tests/streams/test_tls.py::test_tls_connectable[asyncio+eager] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
       > FAILED tests/streams/test_tls.py::test_tls_connectable[trio] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
       > FAILED tests/test_from_thread.py::TestBlockingPortal::test_async_context_manager_error_ignore[asyncio] - ExceptionGroup: multiple unraisable exception warnings (2 sub-exceptions)
       > FAILED tests/test_from_thread.py::TestBlockingPortal::test_async_context_manager_exception_in_task_group[asyncio+uvloop] - ExceptionGroup: multiple unraisable exception warnings (2 sub-exceptions)
       > FAILED tests/streams/test_tls.py::test_tls_connectable[asyncio] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
       > FAILED tests/test_functools.py::TestAsyncLRUCache::test_no_caching[asyncio+eager-0] - ExceptionGroup: multiple unraisable exception warnings (2 sub-exceptions)
       > ERROR tests/streams/test_tls.py::test_tls_connectable[asyncio+eager] - ExceptionGroup: multiple unraisable exception warnings (2 sub-exceptions)
       > ======= 7 failed, 2594 passed, 102 skipped, 5 xfailed, 1 error in 38.98s =======
       For full logs, run:
             nix log /nix/store/h595cdhgvy8s9ajn3b4xrpxrwy8isylm-python3.12-anyio-4.14.2.drv
```
