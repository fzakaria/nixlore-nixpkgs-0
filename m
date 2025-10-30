From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.aiohttp
Date: Thu, 30 Oct 2025 09:28:13 +0000
Message-ID: <456948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456948
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11) staging

### Steps to reproduce

nix build with sandbox=true

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/awy693wv0jglzrq6l5p9sw9gi12zzhb2-python3.13-aiohttp-3.13.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9jydv2phw1k7kcamhkhhkm7yi903s8kp-python3.13-aiohttp-3.13.1-dist
         /nix/store/bslrqv97sa2ab62d8wm8zcd9k9v3irwd-python3.13-aiohttp-3.13.1
       Last 1000 log lines:
...
       >
       > =================================== FAILURES ===================================
       > __________________________ test_invalid_idna[pyloop] ___________________________
       > [gw0] linux -- Python 3.13.9 /nix/store/aqwd0fk57ivrms6va3w0as74fcwy3spm-python3-3.13.9/bin/python3.13
       >
       > self = <aiohttp.resolver.AsyncResolver object at 0xffffed2603b0>
       > host = 'owhefopw.com', port = 80, family = <AddressFamily.AF_UNSPEC: 0>
       >
       >     async def resolve(
       >         self, host: str, port: int = 0, family: socket.AddressFamily = socket.AF_INET
       >     ) -> List[ResolveResult]:
       >         try:
       > >           resp = await self._resolver.getaddrinfo(
       >                 host,
       >                 port=port,
       >                 type=socket.SOCK_STREAM,
       >                 family=family,
       >                 flags=_AI_ADDRCONFIG,
       >             )
       > E           aiodns.error.DNSError: (11, 'Could not contact DNS servers')
       >
       > family     = <AddressFamily.AF_UNSPEC: 0>
       > host       = 'owhefopw.com'
       > msg        = 'Could not contact DNS servers'
       > port       = 80
       > self       = <aiohttp.resolver.AsyncResolver object at 0xffffed2603b0>
       >
       > /nix/store/bslrqv97sa2ab62d8wm8zcd9k9v3irwd-python3.13-aiohttp-3.13.1/lib/python3.13/site-packages/aiohttp/resolver.py:117: DNSError
       >
       > The above exception was the direct cause of the following exception:
       >
       > self = <aiohttp.connector.TCPConnector object at 0xffffee695bd0>
       > req = <aiohttp.client_reqrep.ClientRequest object at 0xffffee680f50>
       > traces = []
       > timeout = ClientTimeout(total=300, connect=None, sock_read=None, sock_connect=30, ceil_threshold=5)
       >
       >     async def _create_direct_connection(
       >         self,
       >         req: ClientRequest,
       >         traces: List["Trace"],
       >         timeout: "ClientTimeout",
       >         *,
       >         client_error: Type[Exception] = ClientConnectorError,
       >     ) -> Tuple[asyncio.Transport, ResponseHandler]:
       >         sslcontext = self._get_ssl_context(req)
       >         fingerprint = self._get_fingerprint(req)
       >     
       >         host = req.url.raw_host
       >         assert host is not None
       >         # Replace multiple trailing dots with a single one.
       >         # A trailing dot is only present for fully-qualified domain names.
       >         # See https://github.com/aio-libs/aiohttp/pull/7364.
       >         if host.endswith(".."):
       >             host = host.rstrip(".") + "."
       >         port = req.port
       >         assert port is not None
       >         try:
       >             # Cancelling this lookup should not cancel the underlying lookup
       >             #  or else the cancel event will get broadcast to all the waiters
       >             #  across all connections.
       > >           hosts = await self._resolve_host(host, port, traces=traces)
       >                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >
       > client_error = <class 'aiohttp.client_exceptions.ClientConnectorError'>
       > fingerprint = None
       > host       = 'owhefopw.com'
       > port       = 80
       > req        = <aiohttp.client_reqrep.ClientRequest object at 0xffffee680f50>
       > self       = <aiohttp.connector.TCPConnector object at 0xffffee695bd0>
       > sslcontext = None
       > timeout    = ClientTimeout(total=300, connect=None, sock_read=None, sock_connect=30, ceil_threshold=5)
       > traces     = []
       >
       > /nix/store/bslrqv97sa2ab62d8wm8zcd9k9v3irwd-python3.13-aiohttp-3.13.1/lib/python3.13/site-packages/aiohttp/connector.py:1532:
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       > /nix/store/bslrqv97sa2ab62d8wm8zcd9k9v3irwd-python3.13-aiohttp-3.13.1/lib/python3.13/site-packages/aiohttp/connector.py:1148: in _resolve_host
       >     return await asyncio.shield(resolved_host_task)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >         coro       = <coroutine object TCPConnector._resolve_host_with_throttle at 0xffffef11c4c0>
       >         futures    = set()
       >         host       = 'owhefopw.com'
       >         key        = ('owhefopw.com', 80)
       >         loop       = <_UnixSelectorEventLoop running=False closed=False debug=False>
       >         port       = 80
       >         resolved_host_task = <Task finished name='Task-4174' exception=OSError(None, 'Could not contact DNS servers')>
       >         self       = <aiohttp.connector.TCPConnector object at 0xffffee695bd0>
       >         traces     = []
       > /nix/store/bslrqv97sa2ab62d8wm8zcd9k9v3irwd-python3.13-aiohttp-3.13.1/lib/python3.13/site-packages/aiohttp/connector.py:1179: in _resolve_host_with_throttle
       >     addrs = await self._resolver.resolve(host, port, family=self._family)
       >             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >         futures    = set()
       >         host       = 'owhefopw.com'
       >         key        = ('owhefopw.com', 80)
       >         port       = 80
       >         self       = <aiohttp.connector.TCPConnector object at 0xffffee695bd0>
       >         traces     = []
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > self = <aiohttp.resolver.AsyncResolver object at 0xffffed2603b0>
       > host = 'owhefopw.com', port = 80, family = <AddressFamily.AF_UNSPEC: 0>
       >
       >     async def resolve(
       >         self, host: str, port: int = 0, family: socket.AddressFamily = socket.AF_INET
       >     ) -> List[ResolveResult]:
       >         try:
       >             resp = await self._resolver.getaddrinfo(
       >                 host,
       >                 port=port,
       >                 type=socket.SOCK_STREAM,
       >                 family=family,
       >                 flags=_AI_ADDRCONFIG,
       >             )
       >         except aiodns.error.DNSError as exc:
       >             msg = exc.args[1] if len(exc.args) >= 1 else "DNS lookup failed"
       > >           raise OSError(None, msg) from exc
       > E           OSError: [Errno None] Could not contact DNS servers
       >
       > family     = <AddressFamily.AF_UNSPEC: 0>
       > host       = 'owhefopw.com'
       > msg        = 'Could not contact DNS servers'
       > port       = 80
       > self       = <aiohttp.resolver.AsyncResolver object at 0xffffed2603b0>
       >
       > /nix/store/bslrqv97sa2ab62d8wm8zcd9k9v3irwd-python3.13-aiohttp-3.13.1/lib/python3.13/site-packages/aiohttp/resolver.py:126: OSError
       >
       > The above exception was the direct cause of the following exception:
       >
       >     async def test_invalid_idna() -> None:
       >         session = aiohttp.ClientSession()
       >         try:
       >             with pytest.raises(aiohttp.InvalidURL):
       > >               await session.get("http://\u2061owhefopw.com")
       >
       > session    = <aiohttp.client.ClientSession object at 0xffffee697250>
       >
       > tests/test_client_functional.py:3212:
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       > /nix/store/bslrqv97sa2ab62d8wm8zcd9k9v3irwd-python3.13-aiohttp-3.13.1/lib/python3.13/site-packages/aiohttp/client.py:786: in _request
       >     resp = await handler(req)
       >            ^^^^^^^^^^^^^^^^^^
       >         _connect_and_send_request = <function ClientSession._request.<locals>._connect_and_send_request at 0xffffec06a0c0>
       >         all_cookies = <BaseCookie: >
       >         allow_redirects = True
       >         auth       = None
       >         auth_from_url = None
       >         auto_decompress = True
       >         chunked    = None
       >         compress   = None
       >         cookies    = None
       >         data       = None
       >         effective_middlewares = ()
       >         expect100  = False
       >         fingerprint = None
       >         handle     = None
       >         handler    = <function ClientSession._request.<locals>._connect_and_send_request at 0xffffec06a0c0>
       >         headers    = <CIMultiDict()>
       >         history    = []
       >         json       = None
       >         max_field_size = 8190
       >         max_line_size = 8190
       >         max_redirects = 10
       >         method     = 'GET'
       >         middlewares = None
       >         params     = {}
       >         proxy      = None
       >         proxy_     = None
       >         proxy_auth = None
       >         proxy_headers = None
       >         raise_for_status = None
       >         read_bufsize = 65536
       >         read_until_eof = True
       >         real_timeout = ClientTimeout(total=300, connect=None, sock_read=None, sock_connect=30, ceil_threshold=5)
       >         redirects  = 0
       >         req        = <aiohttp.client_reqrep.ClientRequest object at 0xffffee680f50>
       >         retry_persistent_connection = True
       >         self       = <aiohttp.client.ClientSession object at 0xffffee697250>
       >         server_hostname = None
       >         skip_auto_headers = None
       >         skip_headers = None
       >         ssl        = True
       >         ssl_context = None
       >         str_or_url = 'http://\u2061owhefopw.com'
       >         timeout    = <_SENTINEL.sentinel: 1>
       >         timer      = <aiohttp.helpers.TimerContext object at 0xffffed327980>
       >         tm         = <aiohttp.helpers.TimeoutHandle object at 0xffffed3248c0>
       >         trace_request_ctx = None
       >         traces     = []
       >         url        = URL('http://owhefopw.com')
       >         verify_ssl = None
       >         version    = HttpVersion(major=1, minor=1)
       > /nix/store/bslrqv97sa2ab62d8wm8zcd9k9v3irwd-python3.13-aiohttp-3.13.1/lib/python3.13/site-packages/aiohttp/client.py:741: in _connect_and_send_request
       >     conn = await self._connector.connect(
       >         auto_decompress = True
       >         max_field_size = 8190
       >         max_line_size = 8190
       >         read_bufsize = 65536
       >         read_until_eof = True
       >         real_timeout = ClientTimeout(total=300, connect=None, sock_read=None, sock_connect=30, ceil_threshold=5)
       >         req        = <aiohttp.client_reqrep.ClientRequest object at 0xffffee680f50>
       >         self       = <aiohttp.client.ClientSession object at 0xffffee697250>
       >         timer      = <aiohttp.helpers.TimerContext object at 0xffffed327980>
       >         traces     = []
       > /nix/store/bslrqv97sa2ab62d8wm8zcd9k9v3irwd-python3.13-aiohttp-3.13.1/lib/python3.13/site-packages/aiohttp/connector.py:642: in connect
       >     proto = await self._create_connection(req, traces, timeout)
       >             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >         conn       = None
       >         key        = ConnectionKey(host='owhefopw.com', port=80, is_ssl=False, ssl=True, proxy=None, proxy_auth=None, proxy_headers_hash=None)
       >         placeholder = <aiohttp.connector._TransportPlaceholder object at 0xffffed2b4070>
       >         req        = <aiohttp.client_reqrep.ClientRequest object at 0xffffee680f50>
       >         self       = <aiohttp.connector.TCPConnector object at 0xffffee695bd0>
       >         timeout    = ClientTimeout(total=300, connect=None, sock_read=None, sock_connect=30, ceil_threshold=5)
       >         traces     = []
       > /nix/store/bslrqv97sa2ab62d8wm8zcd9k9v3irwd-python3.13-aiohttp-3.13.1/lib/python3.13/site-packages/aiohttp/connector.py:1209: in _create_connection
       >     _, proto = await self._create_direct_connection(req, traces, timeout)
       >                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >         req        = <aiohttp.client_reqrep.ClientRequest object at 0xffffee680f50>
       >         self       = <aiohttp.connector.TCPConnector object at 0xffffee695bd0>
       >         timeout    = ClientTimeout(total=300, connect=None, sock_read=None, sock_connect=30, ceil_threshold=5)
       >         traces     = []
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > self = <aiohttp.connector.TCPConnector object at 0xffffee695bd0>
       > req = <aiohttp.client_reqrep.ClientRequest object at 0xffffee680f50>
       > traces = []
       > timeout = ClientTimeout(total=300, connect=None, sock_read=None, sock_connect=30, ceil_threshold=5)
       >
       >     async def _create_direct_connection(
       >         self,
       >         req: ClientRequest,
       >         traces: List["Trace"],
       >         timeout: "ClientTimeout",
       >         *,
       >         client_error: Type[Exception] = ClientConnectorError,
       >     ) -> Tuple[asyncio.Transport, ResponseHandler]:
       >         sslcontext = self._get_ssl_context(req)
       >         fingerprint = self._get_fingerprint(req)
       >     
       >         host = req.url.raw_host
       >         assert host is not None
       >         # Replace multiple trailing dots with a single one.
       >         # A trailing dot is only present for fully-qualified domain names.
       >         # See https://github.com/aio-libs/aiohttp/pull/7364.
       >         if host.endswith(".."):
       >             host = host.rstrip(".") + "."
       >         port = req.port
       >         assert port is not None
       >         try:
       >             # Cancelling this lookup should not cancel the underlying lookup
       >             #  or else the cancel event will get broadcast to all the waiters
       >             #  across all connections.
       >             hosts = await self._resolve_host(host, port, traces=traces)
       >         except OSError as exc:
       >             if exc.errno is None and isinstance(exc, asyncio.TimeoutError):
       >                 raise
       >             # in case of proxy it is not ClientProxyConnectionError
       >             # it is problem of resolving proxy ip itself
       > >           raise ClientConnectorDNSError(req.connection_key, exc) from exc
       > E           aiohttp.client_exceptions.ClientConnectorDNSError: Cannot connect to host owhefopw.com:80 ssl:default [Could not contact DNS servers]
       >
       > client_error = <class 'aiohttp.client_exceptions.ClientConnectorError'>
       > fingerprint = None
       > host       = 'owhefopw.com'
       > port       = 80
       > req        = <aiohttp.client_reqrep.ClientRequest object at 0xffffee680f50>
       > self       = <aiohttp.connector.TCPConnector object at 0xffffee695bd0>
       > sslcontext = None
       > timeout    = ClientTimeout(total=300, connect=None, sock_read=None, sock_connect=30, ceil_threshold=5)
       > traces     = []
       >
       > /nix/store/bslrqv97sa2ab62d8wm8zcd9k9v3irwd-python3.13-aiohttp-3.13.1/lib/python3.13/site-packages/aiohttp/connector.py:1538: ClientConnectorDNSError
       > ------------------------------ Captured log call -------------------------------
       > WARNING  aiodns:__init__.py:97 Failed to create DNS resolver channel with automatic monitoring of resolver configuration changes. This usually means the system ran out of inotify watches. Falling back to socket state callback. Consider increasing the system inotify watch limit: Failed to initialize c-ares channel
       > ============================= slowest 10 durations =============================
       > 9.53s call     tests/test_run_app.py::TestShutdown::test_shutdown_new_conn_rejected
       > 4.01s call     tests/test_run_app.py::TestShutdown::test_shutdown_pending_handler_responds
       > 2.52s call     tests/test_run_app.py::TestShutdown::test_shutdown_wait_for_handler
       > 2.41s call     tests/test_run_app.py::TestShutdown::test_shutdown_handler_cancellation_suppressed
       > 2.01s call     tests/test_client_functional.py::test_read_timeout_between_chunks[pyloop]
       > 2.01s call     tests/test_client_functional.py::test_set_cookies_max_age[pyloop]
       > 1.63s call     tests/test_run_app.py::TestShutdown::test_shutdown_timeout_handler
       > 1.52s call     tests/test_run_app.py::TestShutdown::test_shutdown_timeout_not_reached
       > 1.02s call     tests/test_client_functional.py::test_readline_error_on_conn_close[pyloop]
       > 1.01s call     tests/test_run_app.py::TestShutdown::test_shutdown_close_websockets
       > =========================== short test summary info ============================
       > SKIPPED [1] tests/autobahn/test_autobahn.py:13: could not import 'python_on_whales': No module named 'python_on_whales'
       > SKIPPED [1] tests/test_client_session.py:377: This test is for Python < 3.11 runtime warning behavior
       > SKIPPED [1] tests/test_client_session.py:1144: The check is applied in DEBUG mode only
       > SKIPPED [1] tests/test_connector.py:2078: This test is for Python < 3.11 runtime warning behavior
       > SKIPPED [1] tests/test_connector.py:2161: Test for Python < 3.11
       > SKIPPED [1] tests/test_connector.py:2488: This test is for Python < 3.11 runtime warning behavior
       > SKIPPED [1] tests/test_connector.py:3667: Proactor Event loop present only in Windows
       > SKIPPED [1] tests/test_connector.py:3675: Proactor Event loop present only in Windows
       > SKIPPED [1] tests/test_connector.py:3686: Proactor Event loop present only in Windows
       > SKIPPED [1] tests/test_connector.py:3886: Proactor Event loop present only in Windows
       > SKIPPED [1] tests/test_cookie_helpers.py:431: Partitioned cookies support requires Python 3.14+
       > SKIPPED [1] tests/test_cookie_helpers.py:490: Partitioned cookies support requires Python 3.14+
       > SKIPPED [1] tests/test_cookie_helpers.py:530: Partitioned cookies support requires Python 3.14+
       > SKIPPED [1] tests/test_multipart_helpers.py:99: need more smart parser which respects quoted text
       > SKIPPED [1] tests/test_multipart_helpers.py:446: should raise decoding error: %82 is invalid for latin1
       > SKIPPED [1] tests/test_multipart_helpers.py:455: should raise decoding error: %E4 is invalid for utf-8
       > SKIPPED [1] tests/test_multipart_helpers.py:510: urllib.parse.unquote is tolerate to standalone % chars
       > SKIPPED [1] tests/test_multipart_helpers.py:519: urllib.parse.unquote is tolerate to standalone % chars
       > SKIPPED [1] tests/test_proxy_functional.py:133: asyncio on this python supports TLS in TLS
       > SKIPPED [1] tests/test_proxy_functional.py:426: we need to reconsider how we test this
       > SKIPPED [1] tests/test_proxy_functional.py:448: we need to reconsider how we test this
       > SKIPPED [1] tests/test_resolver.py:467: aiodns <3.2.0 required
       > SKIPPED [1] tests/test_urldispatch.py:1021: aiohttp folder is not placed in user's HOME
       > SKIPPED [1] tests/test_web_response.py:924: No partitioned support
       > SKIPPED [1] tests/test_web_runner.py:139: Proactor Event loop present only in Windows
       > SKIPPED [1] tests/test_web_runner.py:151: Proactor Event loop present only in Windows
       > SKIPPED [1] tests/test_web_app.py:378: The check is applied in DEBUG mode only
       > XFAIL tests/test_connector.py::test_del_with_scheduled_cleanup[pyloop]
       > XFAIL tests/test_cookie_helpers.py::test_parse_cookie_gstate_header - https://github.com/aio-libs/aiohttp/issues/11632
       > XFAIL tests/test_client_functional.py::test_broken_connection[pyloop]
       > XFAIL tests/test_http_parser.py::test_parse_unusual_request_line[c-parser-pyloop] - Regression test for Py parser. May match C behaviour later.
       > XFAIL tests/test_http_parser.py::test_parse_uri_utf8[c-parser-pyloop] - Not valid HTTP. Maybe update py-parser to reject later.
       > XFAIL tests/test_http_parser.py::test_http_request_parser_utf8_request_line[c-parser-pyloop] - Regression test for Py parser. May match C behaviour later.
       > XFAIL tests/test_websocket_parser.py::test_parse_frame_header_new_data_err[pyloop]
       > FAILED tests/test_client_functional.py::test_invalid_idna[pyloop] - aiohttp.client_exceptions.ClientConnectorDNSError: Cannot connect to host o...
       > ====== 1 failed, 4231 passed, 27 skipped, 7 xfailed in 109.38s (0:01:49) =======
       For full logs, run:
         nix log /nix/store/awy693wv0jglzrq6l5p9sw9gi12zzhb2-python3.13-aiohttp-3.13.1.drv
```
### Additional context

_No response_

### System metadata

aarch64-linux

### Notify maintainers

@dotlambda

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456948
