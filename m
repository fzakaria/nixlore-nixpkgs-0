From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: multiple fixes
Date: Fri, 02 Oct 2026 08:59:17 +0000
Message-ID: <569264.c5948658782@nixpkgs.nixlore.dev>
In-Reply-To: <569264@nixpkgs.nixlore.dev>
References: <569264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569264#issuecomment-5948658782
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure is a dependency:

```
Build of /nix/store/dnh744n9k9v1znb01nfsqsz16ccxj470-python3.12-anyio-4.14.2-dist,
/nix/store/94i7mx9nm90mmpgfw43ll0balk1p3k9y-python3.12-anyio-4.14.2
```

I couldn't display the error on your Hydra; building that myself shows:

```
FAILED tests/streams/test_tls.py::test_tls_connectable[asyncio] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
FAILED tests/streams/test_tls.py::test_tls_connectable[asyncio+uvloop] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
FAILED tests/streams/test_tls.py::test_tls_connectable[asyncio+eager] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
FAILED tests/streams/test_tls.py::test_tls_connectable[trio] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
FAILED tests/test_functools.py::TestReduce::test_not_iterable[asyncio] - ExceptionGroup: multiple unraisable exception warnings (2 sub-exceptions)
ERROR tests/streams/test_tls.py::test_tls_connectable[asyncio+uvloop] - ExceptionGroup: multiple unraisable exception warnings (2 sub-exceptions)
ERROR tests/streams/test_tls.py::test_tls_connectable[trio] - ExceptionGroup: multiple unraisable exception warnings (4 sub-exceptions)
====== 5 failed, 2596 passed, 102 skipped, 5 xfailed, 2 errors in 11.96s =======
error: Cannot build '/nix/store/h595cdhgvy8s9ajn3b4xrpxrwy8isylm-python3.12-anyio-4.14.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/94i7mx9nm90mmpgfw43ll0balk1p3k9y-python3.12-anyio-4.14.2
         /nix/store/dnh744n9k9v1znb01nfsqsz16ccxj470-python3.12-anyio-4.14.2-dist
```

That is, `python312Packages.anyio` failing; `python3Packages.anyio` works fine (which is `python314Packages.anyio`; `python313Packages.anyio` also works -- both fetch from cache.nixos.org).
