From: "TheCataliasTNT2k" <TheCataliasTNT2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: papgerless-ngx-2.19.6
Date: Sat, 21 Mar 2026 19:48:58 +0000
Message-ID: <502019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502019
X-GitHub-Login: TheCataliasTNT2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Try to build the mentioned package.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
psycopg> =================================== FAILURES ===================================
psycopg> __________________ test_reconnect_after_grow_failed[asyncio] ___________________
psycopg> 
psycopg> proxy = <tests.fix_proxy.Proxy object at 0x7fffb0e5f6f0>
psycopg> 
psycopg>     @pytest.mark.slow
psycopg>     async def test_reconnect_after_grow_failed(proxy):
psycopg>         # Retry reconnection after a failed connection attempt has put the pool
psycopg>         # in grow mode. See issue #370.
psycopg>         proxy.stop()
psycopg>     
psycopg>         ev = AEvent()
psycopg>     
psycopg>         def failed(pool):
psycopg>             ev.set()
psycopg>     
psycopg>         async with pool.AsyncConnectionPool(
psycopg>             proxy.client_dsn, min_size=4, reconnect_timeout=1.0, reconnect_failed=failed
psycopg>         ) as p:
psycopg>             assert await ev.wait_timeout(2.0)
psycopg>     
psycopg>             with pytest.raises(pool.PoolTimeout):
psycopg>                 async with p.connection(timeout=0.5) as conn:
psycopg>                     pass
psycopg>     
psycopg>             ev.clear()
psycopg>             assert await ev.wait_timeout(2.0)
psycopg>     
psycopg>             proxy.start()
psycopg>     
psycopg>             async with p.connection(timeout=2) as conn:
psycopg> >               await conn.execute("select 1")
psycopg> 
psycopg> tests/pool/test_pool_async.py:596: 
psycopg> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
psycopg> 
psycopg> self = <psycopg.AsyncConnection [BAD] at 0x7fffafcfda90>, query = 'select 1'
psycopg> params = None
psycopg> 
psycopg>     async def execute(
psycopg>         self,
psycopg>         query: Query,
psycopg>         params: Params | None = None,
psycopg>         *,
psycopg>         prepare: bool | None = None,
psycopg>         binary: bool = False,
psycopg>     ) -> AsyncCursor[Row]:
psycopg>         """Execute a query and return a cursor to read its results."""
psycopg>         try:
psycopg>             cur = self.cursor()
psycopg>             if binary:
psycopg>                 cur.format = BINARY
psycopg>     
psycopg>             return await cur.execute(query, params, prepare=prepare)
psycopg>     
psycopg>         except e._NO_TRACEBACK as ex:
psycopg> >           raise ex.with_traceback(None)
psycopg> E           psycopg.OperationalError: consuming input failed: server closed the connection unexpectedly
psycopg> E           	This probably means the server terminated abnormally
psycopg> E           	before or while processing the request.
psycopg> 
psycopg> /nix/store/3qdb7nmqz5g8bhgd4dkcsr4zlgrprxd2-python3.13-psycopg-3.2.12/lib/python3.13/site-packages/psycopg/connection_async.py:295: OperationalError
psycopg> ----------------------------- Captured stderr call -----------------------------
psycopg> /nix/store/ps75c6g8zmc01616hlm3jgc93yy4763d-python3.13-pproxy-2.7.9/lib/python3.13/site-packages/pproxy/__doc__.py:14: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
psycopg>   from pkg_resources import get_distribution
psycopg> /build/source/tools/pproxy_fix.py:18: DeprecationWarning: There is no current event loop
psycopg>   asyncio.get_event_loop()
psycopg> Task was destroyed but it is pending!
psycopg> task: <Task pending name='Task-13' coro=<BaseProtocol.channel() done, defined at /nix/store/ps75c6g8zmc01616hlm3jgc93yy4763d-python3.13-pproxy-2.7.9/lib/python3.13/site-packages/pproxy/proto.py:56> wait_for=<Future pending cb=[Task.task_wakeup()]>>
psycopg> Task was destroyed but it is pending!
psycopg> task: <Task pending name='Task-14' coro=<BaseProtocol.channel() done, defined at /nix/store/ps75c6g8zmc01616hlm3jgc93yy4763d-python3.13-pproxy-2.7.9/lib/python3.13/site-packages/pproxy/proto.py:56> wait_for=<Future pending cb=[Task.task_wakeup()]>>
psycopg> ------------------------------ Captured log call -------------------------------
psycopg> WARNING  psycopg.pool:pool_async.py:690 error connecting in 'pool-25': connection failed: connection to server at "127.0.0.1", port 43159 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool_async.py:690 error connecting in 'pool-25': connection failed: connection to server at "127.0.0.1", port 43159 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool_async.py:690 error connecting in 'pool-25': connection failed: connection to server at "127.0.0.1", port 43159 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool_async.py:690 error connecting in 'pool-25': connection failed: connection to server at "127.0.0.1", port 43159 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool_async.py:690 error connecting in 'pool-25': connection failed: connection to server at "127.0.0.1", port 43159 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool_async.py:690 error connecting in 'pool-25': connection failed: connection to server at "127.0.0.1", port 43159 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool_async.py:692 reconnection attempt in pool 'pool-25' failed after 1.0 sec
psycopg> WARNING  psycopg.pool:pool_async.py:690 error connecting in 'pool-25': connection failed: connection to server at "127.0.0.1", port 43159 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool_async.py:692 reconnection attempt in pool 'pool-25' failed after 1.0 sec
psycopg> WARNING  psycopg.pool:pool_async.py:690 error connecting in 'pool-25': connection failed: connection to server at "127.0.0.1", port 43159 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool_async.py:690 error connecting in 'pool-25': connection failed: connection to server at "127.0.0.1", port 43159 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool_async.py:692 reconnection attempt in pool 'pool-25' failed after 1.0 sec
psycopg> WARNING  psycopg.pool:pool_async.py:690 error connecting in 'pool-25': connection failed: connection to server at "127.0.0.1", port 43159 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool_async.py:692 reconnection attempt in pool 'pool-25' failed after 1.0 sec
psycopg> WARNING  psycopg.pool:pool_async.py:690 error connecting in 'pool-25': connection failed: connection to server at "127.0.0.1", port 43159 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool_async.py:692 reconnection attempt in pool 'pool-25' failed after 1.0 sec
psycopg> WARNING  psycopg.pool:pool_async.py:742 discarding closed connection: <psycopg.AsyncConnection [BAD] at 0x7fffafcfda90>
psycopg> _________________________ test_stats_connect[asyncio] __________________________
psycopg> 
psycopg> proxy = <tests.fix_proxy.Proxy object at 0x7fffb064fdf0>
psycopg> monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x7fffafda43b0>
psycopg> 
psycopg>     @pytest.mark.slow
psycopg>     async def test_stats_connect(proxy, monkeypatch):
psycopg>         proxy.start()
psycopg>         delay_connection(monkeypatch, 0.2)
psycopg>         async with pool.AsyncConnectionPool(proxy.client_dsn, min_size=3) as p:
psycopg>             await p.wait()
psycopg>             stats = p.get_stats()
psycopg> >           assert stats["connections_num"] == 3
psycopg> E           assert 4 == 3
psycopg> 
psycopg> tests/pool/test_pool_async.py:868: AssertionError
psycopg> ----------------------------- Captured stderr call -----------------------------
psycopg> /nix/store/ps75c6g8zmc01616hlm3jgc93yy4763d-python3.13-pproxy-2.7.9/lib/python3.13/site-packages/pproxy/__doc__.py:14: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
psycopg>   from pkg_resources import get_distribution
psycopg> /build/source/tools/pproxy_fix.py:18: DeprecationWarning: There is no current event loop
psycopg>   asyncio.get_event_loop()
psycopg> Task was destroyed but it is pending!
psycopg> task: <Task pending name='Task-13' coro=<BaseProtocol.channel() done, defined at /nix/store/ps75c6g8zmc01616hlm3jgc93yy4763d-python3.13-pproxy-2.7.9/lib/python3.13/site-packages/pproxy/proto.py:56> wait_for=<Future pending cb=[Task.task_wakeup()]>>
psycopg> Task was destroyed but it is pending!
psycopg> task: <Task pending name='Task-14' coro=<BaseProtocol.channel() done, defined at /nix/store/ps75c6g8zmc01616hlm3jgc93yy4763d-python3.13-pproxy-2.7.9/lib/python3.13/site-packages/pproxy/proto.py:56> wait_for=<Future pending cb=[Task.task_wakeup()]>>
psycopg> ------------------------------ Captured log call -------------------------------
psycopg> WARNING  psycopg.pool:pool_async.py:690 error connecting in 'pool-57': connection failed: connection to server at "127.0.0.1", port 41371 failed: server closed the connection unexpectedly
psycopg> 	This probably means the server terminated abnormally
psycopg> 	before or while processing the request.
psycopg> _______________________ test_reconnect_after_grow_failed _______________________
psycopg> 
psycopg> proxy = <tests.fix_proxy.Proxy object at 0x7fffb04be510>
psycopg> 
psycopg>     @pytest.mark.slow
psycopg>     def test_reconnect_after_grow_failed(proxy):
psycopg>         # Retry reconnection after a failed connection attempt has put the pool
psycopg>         # in grow mode. See issue #370.
psycopg>         proxy.stop()
psycopg>     
psycopg>         ev = Event()
psycopg>     
psycopg>         def failed(pool):
psycopg>             ev.set()
psycopg>     
psycopg>         with pool.ConnectionPool(
psycopg>             proxy.client_dsn, min_size=4, reconnect_timeout=1.0, reconnect_failed=failed
psycopg>         ) as p:
psycopg>             assert ev.wait(2.0)
psycopg>     
psycopg>             with pytest.raises(pool.PoolTimeout):
psycopg>                 with p.connection(timeout=0.5) as conn:
psycopg>                     pass
psycopg>     
psycopg>             ev.clear()
psycopg>             assert ev.wait(2.0)
psycopg>     
psycopg>             proxy.start()
psycopg>     
psycopg>             with p.connection(timeout=2) as conn:
psycopg> >               conn.execute("select 1")
psycopg> 
psycopg> tests/pool/test_pool.py:593: 
psycopg> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
psycopg> 
psycopg> self = <psycopg.Connection [BAD] at 0x7fffb04a8b90>, query = 'select 1'
psycopg> params = None
psycopg> 
psycopg>     def execute(
psycopg>         self,
psycopg>         query: Query,
psycopg>         params: Params | None = None,
psycopg>         *,
psycopg>         prepare: bool | None = None,
psycopg>         binary: bool = False,
psycopg>     ) -> Cursor[Row]:
psycopg>         """Execute a query and return a cursor to read its results."""
psycopg>         try:
psycopg>             cur = self.cursor()
psycopg>             if binary:
psycopg>                 cur.format = BINARY
psycopg>     
psycopg>             return cur.execute(query, params, prepare=prepare)
psycopg>         except e._NO_TRACEBACK as ex:
psycopg> >           raise ex.with_traceback(None)
psycopg> E           psycopg.OperationalError: consuming input failed: server closed the connection unexpectedly
psycopg> E           	This probably means the server terminated abnormally
psycopg> E           	before or while processing the request.
psycopg> 
psycopg> /nix/store/3qdb7nmqz5g8bhgd4dkcsr4zlgrprxd2-python3.13-psycopg-3.2.12/lib/python3.13/site-packages/psycopg/connection.py:269: OperationalError
psycopg> ----------------------------- Captured stderr call -----------------------------
psycopg> /nix/store/ps75c6g8zmc01616hlm3jgc93yy4763d-python3.13-pproxy-2.7.9/lib/python3.13/site-packages/pproxy/__doc__.py:14: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
psycopg>   from pkg_resources import get_distribution
psycopg> /build/source/tools/pproxy_fix.py:18: DeprecationWarning: There is no current event loop
psycopg>   asyncio.get_event_loop()
psycopg> Task was destroyed but it is pending!
psycopg> task: <Task pending name='Task-13' coro=<BaseProtocol.channel() done, defined at /nix/store/ps75c6g8zmc01616hlm3jgc93yy4763d-python3.13-pproxy-2.7.9/lib/python3.13/site-packages/pproxy/proto.py:56> wait_for=<Future pending cb=[Task.task_wakeup()]>>
psycopg> Task was destroyed but it is pending!
psycopg> task: <Task pending name='Task-14' coro=<BaseProtocol.channel() done, defined at /nix/store/ps75c6g8zmc01616hlm3jgc93yy4763d-python3.13-pproxy-2.7.9/lib/python3.13/site-packages/pproxy/proto.py:56> wait_for=<Future pending cb=[Task.task_wakeup()]>>
psycopg> ------------------------------ Captured log call -------------------------------
psycopg> WARNING  psycopg.pool:pool.py:635 error connecting in 'pool-213': connection failed: connection to server at "127.0.0.1", port 38745 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool.py:635 error connecting in 'pool-213': connection failed: connection to server at "127.0.0.1", port 38745 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool.py:635 error connecting in 'pool-213': connection failed: connection to server at "127.0.0.1", port 38745 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool.py:635 error connecting in 'pool-213': connection failed: connection to server at "127.0.0.1", port 38745 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool.py:635 error connecting in 'pool-213': connection failed: connection to server at "127.0.0.1", port 38745 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool.py:635 error connecting in 'pool-213': connection failed: connection to server at "127.0.0.1", port 38745 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool.py:637 reconnection attempt in pool 'pool-213' failed after 1.0 sec
psycopg> WARNING  psycopg.pool:pool.py:635 error connecting in 'pool-213': connection failed: connection to server at "127.0.0.1", port 38745 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool.py:637 reconnection attempt in pool 'pool-213' failed after 1.0 sec
psycopg> WARNING  psycopg.pool:pool.py:635 error connecting in 'pool-213': connection failed: connection to server at "127.0.0.1", port 38745 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool.py:637 reconnection attempt in pool 'pool-213' failed after 1.0 sec
psycopg> WARNING  psycopg.pool:pool.py:635 error connecting in 'pool-213': connection failed: connection to server at "127.0.0.1", port 38745 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool.py:637 reconnection attempt in pool 'pool-213' failed after 1.0 sec
psycopg> WARNING  psycopg.pool:pool.py:635 error connecting in 'pool-213': connection failed: connection to server at "127.0.0.1", port 38745 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool.py:635 error connecting in 'pool-213': connection failed: connection to server at "127.0.0.1", port 38745 failed: Connection refused
psycopg> 	Is the server running on that host and accepting TCP/IP connections?
psycopg> WARNING  psycopg.pool:pool.py:637 reconnection attempt in pool 'pool-213' failed after 1.0 sec
psycopg> WARNING  psycopg.pool:pool.py:685 discarding closed connection: <psycopg.Connection [BAD] at 0x7fffb04a8b90>
psycopg> =========================== short test summary info ============================
psycopg> SKIPPED [1] tests/test_gevent.py:9: could not import 'gevent': No module named 'gevent'
psycopg> SKIPPED [7] tests/fix_pq.py:46: only for libpq < 14
psycopg> SKIPPED [3] tests/fix_pq.py:46: only for libpq < 12
psycopg> SKIPPED [1] tests/test_connection_info.py:47: can't monkeypatch C
psycopg> SKIPPED [8] tests/_test_cursor.py:39: RawCursor only supports positional placeholders
psycopg> SKIPPED [13] tests/fix_pq.py:46: only for libpq < 17
psycopg> SKIPPED [1] tests/test_cursor_common_async.py:172: RawCursor has no query parse cache
psycopg> SKIPPED [1] tests/test_prepared_async.py:181: Python-only debug conn
psycopg> SKIPPED [1] tests/test_waiting_async.py:336: can't open the number of files needed for the test
psycopg> SKIPPED [1] tests/test_transaction_async.py:92: not applicable
psycopg> SKIPPED [1] tests/test_connection_async.py:971: can't monkeypatch C module
psycopg> SKIPPED [1] tests/test_transaction.py:93: not applicable
psycopg> SKIPPED [1] tests/crdb/test_connection_async.py:21: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_connection_async.py:96: only for CockroachDB: autocommit_before_ddl not available
psycopg> SKIPPED [1] tests/crdb/test_connection_async.py:36: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_connection_async.py:16: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_connection_async.py:30: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_connection_async.py:48: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_connection_async.py:58: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_connection_async.py:42: only for CockroachDB
psycopg> SKIPPED [1] tests/test_cursor_common.py:174: RawCursor has no query parse cache
psycopg> SKIPPED [1] tests/test_windows.py:9: windows only test
psycopg> SKIPPED [1] tests/crdb/test_copy_async.py:51: only for CockroachDB
psycopg> SKIPPED [2] tests/crdb/test_copy_async.py:26: only for CockroachDB
psycopg> SKIPPED [2] tests/crdb/test_copy_async.py:137: only for CockroachDB
psycopg> SKIPPED [2] tests/crdb/test_copy_async.py:152: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy_async.py:41: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy_async.py:96: only for CockroachDB
psycopg> SKIPPED [2] tests/crdb/test_copy_async.py:73: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy_async.py:62: only for CockroachDB
psycopg> SKIPPED [2] tests/crdb/test_copy_async.py:120: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy_async.py:168: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy_async.py:181: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy_async.py:109: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy_async.py:84: only for CockroachDB
psycopg> SKIPPED [1] tests/test_tpc_async.py:86: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc_async.py:150: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc_async.py:22: prepared transactions disabled in the database
psycopg> SKIPPED [3] tests/test_tpc_async.py:230: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc_async.py:291: prepared transactions disabled in the database
psycopg> SKIPPED [3] tests/test_tpc_async.py:203: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc_async.py:191: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc_async.py:283: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc_async.py:263: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc_async.py:161: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc_async.py:125: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc_async.py:248: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc_async.py:44: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc_async.py:61: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc_async.py:108: prepared transactions disabled in the database
psycopg> SKIPPED [2] tests/crdb/test_cursor_async.py:28: only for CockroachDB
psycopg> SKIPPED [1] tests/test_generators.py:19: test connection needs no password
psycopg> SKIPPED [1] tests/pq/test_pq.py:28: condition: not os.environ.get('PSYCOPG_TEST_WANT_LIBPQ_IMPORT')
psycopg> SKIPPED [1] tests/pq/test_pq.py:21: condition: not os.environ.get('PSYCOPG_TEST_WANT_LIBPQ_BUILD')
psycopg> SKIPPED [1] tests/test_prepared.py:182: Python-only debug conn
psycopg> SKIPPED [3] tests/fix_pq.py:46: only for libpq < 10
psycopg> SKIPPED [6] tests/types/test_numpy.py:48: not available since numpy >= 2
psycopg> SKIPPED [6] tests/test_waiting.py:328: can't open the number of files needed for the test
psycopg> SKIPPED [2] tests/crdb/test_cursor.py:29: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_connection.py:42: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_connection.py:96: only for CockroachDB: autocommit_before_ddl not available
psycopg> SKIPPED [1] tests/crdb/test_connection.py:30: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_connection.py:58: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_connection.py:48: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_connection.py:17: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_connection.py:22: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_connection.py:36: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_conninfo.py:19: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_conninfo.py:6: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_conninfo.py:10: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_conninfo.py:14: only for CockroachDB
psycopg> SKIPPED [4] tests/test_sql.py:409: not a superuser
psycopg> SKIPPED [2] tests/pool/test_pool_common.py:641: async test only
psycopg> SKIPPED [3] tests/crdb/test_adapt.py:16: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_adapt.py:58: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_adapt.py:32: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_adapt.py:70: only for CockroachDB
psycopg> SKIPPED [1] tests/test_connection_async.py:814: sync test only
psycopg> SKIPPED [1] tests/test_connection_async.py:418: sync test only
psycopg> SKIPPED [1] tests/test_connection_async.py:766: sync test only
psycopg> SKIPPED [1] tests/crdb/test_no_crdb.py:14: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/pq/test_pgconn.py:675: cannot create a PostgreSQL role: permission denied to create role
psycopg> DETAIL:  Only roles with the CREATEROLE attribute may create roles.
psycopg> SKIPPED [1] tests/pq/test_pgconn.py:649: condition: sys.platform == 'linux'
psycopg> SKIPPED [1] tests/fix_pq.py:46: only for libpq < 16
psycopg> SKIPPED [1] tests/pool/test_pool_null.py:447: async test only
psycopg> SKIPPED [18] tests/types/test_shapely.py:113: can't create extension postgis: extension "postgis" is not available
psycopg> DETAIL:  Could not open extension control file "/nix/store/avg1rhq9w93k03qmdaklazcsapn45zpd-postgresql-17.9/share/postgresql/extension/postgis.control": No such file or directory.
psycopg> HINT:  The extension must first be installed on the system where PostgreSQL is running.
psycopg> SKIPPED [2] tests/types/test_shapely.py:132: can't create extension postgis: extension "postgis" is not available
psycopg> DETAIL:  Could not open extension control file "/nix/store/avg1rhq9w93k03qmdaklazcsapn45zpd-postgresql-17.9/share/postgresql/extension/postgis.control": No such file or directory.
psycopg> HINT:  The extension must first be installed on the system where PostgreSQL is running.
psycopg> SKIPPED [6] tests/types/test_shapely.py:104: can't create extension postgis: extension "postgis" is not available
psycopg> DETAIL:  Could not open extension control file "/nix/store/avg1rhq9w93k03qmdaklazcsapn45zpd-postgresql-17.9/share/postgresql/extension/postgis.control": No such file or directory.
psycopg> HINT:  The extension must first be installed on the system where PostgreSQL is running.
psycopg> SKIPPED [1] tests/dbapi20_tpc.py:93: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/dbapi20_tpc.py:28: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/dbapi20_tpc.py:129: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/dbapi20_tpc.py:70: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/dbapi20_tpc.py:105: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/dbapi20_tpc.py:81: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/dbapi20_tpc.py:59: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/dbapi20_tpc.py:141: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/dbapi20_tpc.py:48: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/dbapi20_tpc.py:117: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_connection.py:397: async test only
psycopg> SKIPPED [3] tests/test_connection.py:679: async test only
psycopg> SKIPPED [1] tests/test_connection.py:966: can't monkeypatch C module
psycopg> SKIPPED [1] tests/pool/test_pool.py:935: async test only
psycopg> SKIPPED [1] tests/test_tpc.py:195: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc.py:112: prepared transactions disabled in the database
psycopg> SKIPPED [3] tests/test_tpc.py:206: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc.py:154: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc.py:283: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc.py:26: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc.py:275: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc.py:257: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc.py:165: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc.py:244: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc.py:129: prepared transactions disabled in the database
psycopg> SKIPPED [3] tests/test_tpc.py:228: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc.py:65: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc.py:90: prepared transactions disabled in the database
psycopg> SKIPPED [1] tests/test_tpc.py:48: prepared transactions disabled in the database
psycopg> SKIPPED [2] tests/crdb/test_copy.py:74: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy.py:110: only for CockroachDB
psycopg> SKIPPED [2] tests/crdb/test_copy.py:121: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy.py:180: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy.py:52: only for CockroachDB
psycopg> SKIPPED [2] tests/crdb/test_copy.py:138: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy.py:63: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy.py:85: only for CockroachDB
psycopg> SKIPPED [2] tests/crdb/test_copy.py:153: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy.py:42: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy.py:167: only for CockroachDB
psycopg> SKIPPED [1] tests/crdb/test_copy.py:97: only for CockroachDB
psycopg> SKIPPED [2] tests/crdb/test_copy.py:27: only for CockroachDB
psycopg> XFAIL tests/types/test_string.py::test_quote_percent
psycopg> XFAIL tests/types/test_datetime.py::TestDateTimeTz::test_load_datetimetz_tzname[MDY-Postgres-2000,1,1~2-2000-01-01]
psycopg> XFAIL tests/types/test_datetime.py::TestDateTimeTz::test_load_datetimetz_tzname[DMY-Postgres-2000,1,1~2-2000-01-01]
psycopg> XFAIL tests/types/test_datetime.py::TestDateTimeTz::test_load_datetimetz_tzname[YMD-Postgres-2000,1,1~2-2000-01-01]
psycopg> XFAIL tests/types/test_datetime.py::TestDateTimeTz::test_load_datetimetz_tzname[MDY-SQL-2000,1,1~2-2000-01-01]
psycopg> XFAIL tests/types/test_datetime.py::TestDateTimeTz::test_load_datetimetz_tzname[DMY-German-2000,1,1~2-2000-01-01]
psycopg> XFAIL tests/types/test_datetime.py::TestDateTimeTz::test_load_datetimetz_tzname[MDY-German-2000,1,1~2-2000-01-01]
psycopg> XFAIL tests/types/test_datetime.py::TestDateTimeTz::test_load_datetimetz_tzname[DMY-SQL-2000,1,1~2-2000-01-01]
psycopg> XFAIL tests/types/test_datetime.py::TestDateTimeTz::test_load_datetimetz_tzname[YMD-SQL-2000,1,1~2-2000-01-01]
psycopg> XFAIL tests/types/test_datetime.py::TestDateTimeTz::test_load_datetimetz_tzname[YMD-German-2000,1,1~2-2000-01-01]
psycopg> XFAIL tests/types/test_datetime.py::TestInterval::test_load_interval_intervalstyle[postgres_verbose-1d,1s-1 day 1 sec]
psycopg> XFAIL tests/types/test_datetime.py::TestInterval::test_load_interval_intervalstyle[iso_8601-1d,1s-1 day 1 sec]
psycopg> XFAIL tests/types/test_datetime.py::TestInterval::test_load_interval_intervalstyle[sql_standard-1d,1s-1 day 1 sec]
psycopg> XFAIL tests/types/test_multirange.py::test_dump_builtin_array_with_cast[b-nummultirange] - can't dump array of untyped binary multirange without cast
psycopg> XFAIL tests/types/test_multirange.py::test_dump_builtin_array[b-tsmultirange] - can't dump array of untyped binary multirange without cast
psycopg> XFAIL tests/types/test_multirange.py::test_dump_builtin_array_with_cast[b-int8multirange] - can't dump array of untyped binary multirange without cast
psycopg> XFAIL tests/types/test_multirange.py::test_dump_builtin_array_with_cast[b-int4multirange] - can't dump array of untyped binary multirange without cast
psycopg> XFAIL tests/types/test_multirange.py::test_dump_builtin_array_with_cast[b-datemultirange] - can't dump array of untyped binary multirange without cast
psycopg> XFAIL tests/types/test_multirange.py::test_dump_builtin_array[b-tstzmultirange] - can't dump array of untyped binary multirange without cast
psycopg> XFAIL tests/types/test_multirange.py::test_dump_builtin_array[b-datemultirange] - can't dump array of untyped binary multirange without cast
psycopg> XFAIL tests/types/test_multirange.py::test_dump_builtin_array[b-int8multirange] - can't dump array of untyped binary multirange without cast
psycopg> XFAIL tests/types/test_multirange.py::test_dump_builtin_array[b-int4multirange] - can't dump array of untyped binary multirange without cast
psycopg> XFAIL tests/types/test_multirange.py::test_dump_builtin_array_with_cast[b-tsmultirange] - can't dump array of untyped binary multirange without cast
psycopg> XFAIL tests/types/test_multirange.py::test_dump_builtin_array[b-nummultirange] - can't dump array of untyped binary multirange without cast
psycopg> XFAIL tests/types/test_multirange.py::test_dump_builtin_array_with_cast[b-tstzmultirange] - can't dump array of untyped binary multirange without cast
psycopg> XFAIL tests/types/test_range.py::test_dump_builtin_array[b-tstzrange] - can't dump an array of untyped binary range without cast
psycopg> XFAIL tests/types/test_range.py::test_dump_builtin_array_with_cast[b-daterange] - can't dump an array of untyped binary range without cast
psycopg> XFAIL tests/types/test_range.py::test_dump_builtin_array[b-int4range] - can't dump an array of untyped binary range without cast
psycopg> XFAIL tests/types/test_range.py::test_dump_builtin_array_with_cast[b-int4range] - can't dump an array of untyped binary range without cast
psycopg> XFAIL tests/types/test_range.py::test_dump_builtin_array[b-numrange] - can't dump an array of untyped binary range without cast
psycopg> XFAIL tests/types/test_range.py::test_dump_builtin_array[b-tsrange] - can't dump an array of untyped binary range without cast
psycopg> XFAIL tests/types/test_range.py::test_dump_builtin_array_with_cast[b-int8range] - can't dump an array of untyped binary range without cast
psycopg> XFAIL tests/types/test_range.py::test_dump_builtin_array_with_cast[b-numrange] - can't dump an array of untyped binary range without cast
psycopg> XFAIL tests/types/test_range.py::test_dump_builtin_array_with_cast[b-tsrange] - can't dump an array of untyped binary range without cast
psycopg> XFAIL tests/types/test_range.py::test_dump_builtin_array[b-daterange] - can't dump an array of untyped binary range without cast
psycopg> XFAIL tests/types/test_range.py::test_dump_builtin_array_with_cast[b-tstzrange] - can't dump an array of untyped binary range without cast
psycopg> XFAIL tests/types/test_range.py::test_dump_builtin_array[b-int8range] - can't dump an array of untyped binary range without cast
psycopg> FAILED tests/pool/test_pool_async.py::test_reconnect_after_grow_failed[asyncio] - psycopg.OperationalError: consuming input failed: server closed the connect...
psycopg> FAILED tests/pool/test_pool_async.py::test_stats_connect[asyncio] - assert 4 == 3
psycopg> FAILED tests/pool/test_pool.py::test_reconnect_after_grow_failed - psycopg.OperationalError: consuming input failed: server closed the connect...
psycopg> = 3 failed, 5098 passed, 220 skipped, 587 deselected, 37 xfailed in 201.90s (0:03:21) =
psycopg> stopping postgresql
psycopg> waiting for server to shut down....2026-03-21 19:48:41.685 UTC [453] LOG:  received fast shutdown request
psycopg> 2026-03-21 19:48:41.689 UTC [453] LOG:  aborting any active transactions
psycopg> 2026-03-21 19:48:41.691 UTC [453] LOG:  background worker "logical replication launcher" (PID 459) exited with exit code 1
psycopg> 2026-03-21 19:48:41.693 UTC [454] LOG:  shutting down
psycopg> 2026-03-21 19:48:41.696 UTC [454] LOG:  checkpoint starting: shutdown immediate
psycopg> .2026-03-21 19:48:43.058 UTC [454] LOG:  checkpoint complete: wrote 3067 buffers (18.7%); 0 WAL file(s) added, 0 removed, 10 recycled; write=0.348 s, sync=0.879 s, total=1.366 s; sync files=2627, longest=0.007 s, average=0.001 s; distance=164304 kB, estimate=164304 kB; lsn=0/B560A18, redo lsn=0/B560A18
psycopg> 2026-03-21 19:48:43.077 UTC [453] LOG:  database system is shut down
psycopg>  done
psycopg> server stopped
```
### Additional context

Hydra does not try to build the specific version, as setting the `PAPERLESS_OCR_LANGUAGE` setting triggers a specific rebuild.
I do not know, if Hydra tries to build my exact version.

The build itself is fine, the tests are not.
Some tests are failing, after multiple tries I had at least one test failing each time (sometimes multiple), so it seems like a timing problem.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 25.11 (Xantusia), 25.11.20260118.77ef7a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/k2qc4rkw61g6927q0wf040vssy7z51a1-source`

### Notify maintainers

@leona-ya @SuperSandro2000 @erikarvstedt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502019
