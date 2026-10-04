From: "jerome-benoit" <jerome-benoit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.anyio
Date: Sun, 04 Oct 2026 20:29:14 +0000
Message-ID: <570271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570271
X-GitHub-Login: jerome-benoit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

Reproduced on `master` as well; both resolve to the same derivation.

This report was drafted with AI assistance and checked against live sources; every command output quoted below is verbatim.

### Steps to reproduce
```bash
nix build nixpkgs#python312Packages.anyio --no-link
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

Verified indirectly, since `search.nixos.org/backend` returns HTTP 401 to unauthenticated queries. `cache.nixos.org` has no output for `python312Packages.anyio` — `nix build --dry-run` reports it will be built — whereas the sibling packages `python312Packages.requests` and `python312Packages.idna` are both already present in the cache. If Hydra had built anyio successfully, its output would be cached.

### Link to Hydra build job

Not available. `search.nixos.org/backend` requires authentication (`HTTP 401`), so the job page could not be retrieved.

### Relevant log output
```
platform linux -- Python 3.12.15, pytest-9.1.1, pluggy-1.6.0
...
    |   File "/nix/store/94i7mx9nm90mmpgfw43ll0balk1p3k9y-python3.12-anyio-4.14.2/lib/python3.12/site-packages/anyio/streams/tls.py", line 156, in wrap
    |     ssl_object = ssl_context.wrap_bio(
    |                  ^^^^^^^^^^^^^^^^^^^^^
    |   File "/nix/store/v7wvwm1bpm6kzlqgw33m98arm7sw40ln-python3-3.12.15/lib/python3.12/ssl.py", line 469, in wrap_bio
    |     return self.sslobject_class._create(
    |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |   File "/nix/store/v7wvwm1bpm6kzlqgw33m98arm7sw40ln-python3-3.12.15/lib/python3.12/ssl.py", line 808, in _create
    |     raise ValueError("server_hostname can only be specified "
    | ValueError: server_hostname can only be specified in client mode
...
ERROR test_programmatic_anyio_mark.py::test_programmatically_marked[asyncio] - ExceptionGroup: multiple unraisable exception warnings (2 sub-exceptions)
========================== 1 passed, 1 error in 1.38s ==========================
...
FAILED tests/streams/test_tls.py::test_tls_connectable[asyncio+uvloop] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
FAILED tests/streams/test_tls.py::test_tls_connectable[asyncio+eager] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
FAILED tests/streams/test_tls.py::test_tls_connectable[trio] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
FAILED tests/streams/test_tls.py::test_tls_connectable[asyncio] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
FAILED tests/test_pytest_plugin.py::test_programmatic_anyio_mark - AssertionError: assert {'passed': 1,...rors': 1, ...} == {'passed': 2,...rors': 0, ...}
...
ERROR tests/test_contextmanagers.py::TestContextManagerMixin::test_exception[False] - ExceptionGroup: multiple unraisable exception warnings (6 sub-exceptions)
======= 5 failed, 2595 passed, 102 skipped, 5 xfailed, 1 error in 18.04s =======
```
### Additional context

This is fallout from #569117 (python311: 3.11.16 → 3.11.17; python312: 3.12.14 → 3.12.15, merged 2026-10-01), not a packaging change. anyio 4.14.2 built fine before it, and `pkgs/development/python-modules/anyio/default.nix` has not been touched since 2026-07-26.

CPython now validates the arguments of `SSLObject._create()`, reached through `SSLContext.wrap_bio()`, and rejects `server_hostname` in server mode. `test_tls_connectable` passes `hostname="localhost"` to `TLSStream.wrap(..., server_side=True)`. All five failures stem from that one test; the `test_pytest_plugin` assertion and the two `ExceptionGroup` errors are downstream of the same unraisable warning. Note that only one of the two errors is counted in the final tally — the `test_contextmanagers.py` one; the `test_programmatic_anyio_mark.py` error comes from the pytester sub-run whose own summary reads `1 passed, 1 error in 1.38s`.

Upstream fixed this in its own test, after the 4.14.2 release: [agronholm/anyio@818e4ac4](https://github.com/agronholm/anyio/commit/818e4ac441fa27e9fac893496fc5a4fbe0a58689) (2026-10-02, "Don't pass `hostname` to TLSStream.wrap() for the server stream"). It is in no released version, including 4.15.1, the latest on PyPI:
```
$ gh api repos/agronholm/anyio/compare/818e4ac...4.15.1 --jq '{status, ahead_by, behind_by}'
{"ahead_by":0,"behind_by":27,"status":"behind"}
```
#### Scope

The validation was backported to CPython 3.11, 3.12 and 3.13 — but nixpkgs does not yet ship a 3.13 that includes it (see below):

| Branch | Commit | Date |
|---|---|---|
| 3.11 | [bdebbf9b3](https://github.com/python/cpython/commit/bdebbf9b3) | 2026-10-01 |
| 3.12 | [869069d52](https://github.com/python/cpython/commit/869069d52) | 2026-09-30 |
| 3.13 | [f4e43ba52](https://github.com/python/cpython/commit/f4e43ba52) | 2026-09-30 |

nixpkgs currently has python311 3.11.17 and python312 3.12.15, both affected — I reproduced the identical `ValueError` under 3.11.17:
```
$ python3.11 -c "import ssl, _ssl; ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER).wrap_bio(_ssl.MemoryBIO(), _ssl.MemoryBIO(), server_side=True, server_hostname='localhost')"
ValueError: server_hostname can only be specified in client mode
```
`python311Packages.anyio` is not buildable today for an unrelated reason (`error: sphinx-9.1.0 not supported for interpreter python3.11`), but the underlying failure is the same. `python313Packages.anyio` builds fine because nixpkgs has python313 3.13.15, which predates the 3.13 backport. The fix below is therefore guarded on `pythonOlder "3.13"`.

#### Fix

A `fetchpatch` of the upstream commit does **not** apply cleanly to 4.14.2. It carries two hunks: hunk 1 targets `test_receive_invalid_max_bytes`, which was rewritten upstream between 4.14.2 and master (upstream uses memory object streams with `TLSStream.wrap`, 4.14.2 uses a real TCP socket with `wrap_socket`), so line 117 of 4.14.2 is `conn.close()` and the hunk cannot apply at all:
```
$ patch -p1 --dry-run < 818e4ac4.patch
Hunk #1 FAILED at 117.
Hunk #2 succeeded at 615 (offset 11 lines).
1 out of 2 hunks FAILED
```
Only hunk 2 is relevant, and it has to ship as a local patch file — you cannot select a single hunk from a `fetchpatch`.

The smallest fix, which does not depend on patch context, is to skip the test until a release carries the upstream fix. Append to the existing `disabledTests` list in `default.nix` (`lib` and `pythonOlder` are already arguments of that file):
```nix
  ]
  ++ lib.optionals (pythonOlder "3.13") [
    # Python 3.11.17+/3.12.15+ reject server_hostname in server mode; upstream fix:
    # https://github.com/agronholm/anyio/commit/818e4ac441fa27e9fac893496fc5a4fbe0a58689
    "test_tls_connectable"
  ]
```
Alternatively, apply the single relevant hunk as a local patch file:
```nix
  patches = [
    ./patches/python3Packages-anyio-test-tls-connectable.patch
  ];
```
```diff
--- a/tests/streams/test_tls.py
+++ b/tests/streams/test_tls.py
@@ -615,7 +615,6 @@ async def server() -> None:
         async with await TLSStream.wrap(
             server_stream,
             server_side=True,
-            hostname="localhost",
             ssl_context=server_context,
         ) as server_tls_stream:
             message = await server_tls_stream.receive()
```
I verified the `disabledTests` variant locally: `nix build nixpkgs#python312Packages.anyio` fails unmodified and succeeds with it. Once a release containing 818e4ac is out, update anyio and drop the workaround.

### System metadata
```
System: Linux 7.2.8-200.fc44.x86_64 (x86_64-linux)
Nix version: nix (Nix) 2.34.8
```
### Notify maintainers

@hexa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570271
