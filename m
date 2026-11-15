From: "XenGi" <XenGi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.urllib3-future
Date: Sun, 15 Nov 2026 22:22:11 +0000
Message-ID: <588777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588777
X-GitHub-Login: XenGi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

It happens when I build my system.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/353588005

### Relevant log output
```console
=================================== FAILURES ===================================
_________ TestAsyncResponse.test_chunked_decoding_gzip_swallow_garbage _________

self = <test.test_async_response.TestAsyncResponse object at 0x7ffff3f0d270>

    async def test_chunked_decoding_gzip_swallow_garbage(self) -> None:
        compress = zlib.compressobj(6, zlib.DEFLATED, 16 + zlib.MAX_WBITS)
        data = compress.compress(b"foo")
        data += compress.flush()
        data = data * 3 + b"foo"
    
        fp = _make_async_fp(data)
        r = AsyncHTTPResponse(
            fp,
            headers={"content-encoding": "gzip"},
            preload_content=False,
        )
    
>       assert await r.data == b"foofoofoo"
               ^^^^^^^^^^^^

test/test_async_response.py:297: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/gmhzswnh1rh7hqx4kl3cj6m5angwqqlk-python3.13-urllib3-future-2.20.906/lib/python3.13/site-packages/urllib3_future/_async/response.py:277: in data
    return await self.read(cache_content=True)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/gmhzswnh1rh7hqx4kl3cj6m5angwqqlk-python3.13-urllib3-future-2.20.906/lib/python3.13/site-packages/urllib3_future/_async/response.py:517: in read
    data = self._decode(data, decode_content, flush_decoder)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/gmhzswnh1rh7hqx4kl3cj6m5angwqqlk-python3.13-urllib3-future-2.20.906/lib/python3.13/site-packages/urllib3_future/response.py:690: in _decode
    data += self._flush_decoder()
            ^^^^^^^^^^^^^^^^^^^^^
/nix/store/gmhzswnh1rh7hqx4kl3cj6m5angwqqlk-python3.13-urllib3-future-2.20.906/lib/python3.13/site-packages/urllib3_future/response.py:700: in _flush_decoder
    return self._decoder.decompress(b"") + self._decoder.flush()
                                           ^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <urllib3_future.response.GzipDecoder object at 0x7ffff3546650>

    def flush(self) -> bytes:
>       return self._obj.flush()
               ^^^^^^^^^^^^^^^^^
E       zlib.error: Error -3 while decompressing data: incorrect header check

/nix/store/gmhzswnh1rh7hqx4kl3cj6m5angwqqlk-python3.13-urllib3-future-2.20.906/lib/python3.13/site-packages/urllib3_future/response.py:217: error
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:64 Using selector: EpollSelector
___________ TestResponse.test_chunked_decoding_gzip_swallow_garbage ____________

self = <test.test_response.TestResponse object at 0x7ffff3a7d2d0>

    def test_chunked_decoding_gzip_swallow_garbage(self) -> None:
        compress = zlib.compressobj(6, zlib.DEFLATED, 16 + zlib.MAX_WBITS)
        data = compress.compress(b"foo")
        data += compress.flush()
        data = data * 3 + b"foo"
    
        fp = BytesIO(data)
>       r = HTTPResponse(fp, headers={"content-encoding": "gzip"})
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

test/test_response.py:311: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/gmhzswnh1rh7hqx4kl3cj6m5angwqqlk-python3.13-urllib3-future-2.20.906/lib/python3.13/site-packages/urllib3_future/response.py:559: in __init__
    self._body = self.read(decode_content=decode_content)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/gmhzswnh1rh7hqx4kl3cj6m5angwqqlk-python3.13-urllib3-future-2.20.906/lib/python3.13/site-packages/urllib3_future/response.py:1137: in read
    data = self._decode(data, decode_content, flush_decoder)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/gmhzswnh1rh7hqx4kl3cj6m5angwqqlk-python3.13-urllib3-future-2.20.906/lib/python3.13/site-packages/urllib3_future/response.py:690: in _decode
    data += self._flush_decoder()
            ^^^^^^^^^^^^^^^^^^^^^
/nix/store/gmhzswnh1rh7hqx4kl3cj6m5angwqqlk-python3.13-urllib3-future-2.20.906/lib/python3.13/site-packages/urllib3_future/response.py:700: in _flush_decoder
    return self._decoder.decompress(b"") + self._decoder.flush()
                                           ^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <urllib3_future.response.GzipDecoder object at 0x7ffff385a600>

    def flush(self) -> bytes:
>       return self._obj.flush()
               ^^^^^^^^^^^^^^^^^
E       zlib.error: Error -3 while decompressing data: incorrect header check

/nix/store/gmhzswnh1rh7hqx4kl3cj6m5angwqqlk-python3.13-urllib3-future-2.20.906/lib/python3.13/site-packages/urllib3_future/response.py:217: error
_______________ SingleTLSLayerTestCase.test_start_closed_socket ________________

self = <test.test_ssltransport.SingleTLSLayerTestCase object at 0x7ffff351ccd0>

    @pytest.mark.timeout(PER_TEST_TIMEOUT)
    def test_start_closed_socket(self) -> None:
        """Errors generated from an unconnected socket should bubble up."""
        sock = socket.socket(socket.AF_INET)
        context = ssl.create_default_context()
        sock.close()
        with pytest.raises(OSError):
>           SSLTransport(sock, context)

test/test_ssltransport.py:130: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/gmhzswnh1rh7hqx4kl3cj6m5angwqqlk-python3.13-urllib3-future-2.20.906/lib/python3.13/site-packages/urllib3_future/util/ssltransport.py:82: in __init__
    self.sslobj: ssl.SSLObject = ssl_context.wrap_bio(
/nix/store/9qkpw9669q6w9nl6bmh2k35nq76i52nf-python3-3.13.18/lib/python3.13/ssl.py:483: in wrap_bio
    return self.sslobject_class._create(
/nix/store/9qkpw9669q6w9nl6bmh2k35nq76i52nf-python3-3.13.18/lib/python3.13/ssl.py:832: in _create
    _check_sslobject_params(server_side=server_side, context=context,
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

server_side = False, context = <ssl.SSLContext object at 0x7ffff01dd4f0>
server_hostname = None, session = None

    def _check_sslobject_params(server_side, context=None, server_hostname=None, session=None):
        """Raises a ValueError if SSLObject._create() parameters aren't valid.
        """
        if server_side:
            if server_hostname:
                raise ValueError("server_hostname can only be specified "
                                 "in client mode")
            if session is not None:
                raise ValueError("session can only be specified in "
                                 "client mode")
        if context.check_hostname and not server_hostname:
>           raise ValueError("check_hostname requires server_hostname")
E           ValueError: check_hostname requires server_hostname

/nix/store/9qkpw9669q6w9nl6bmh2k35nq76i52nf-python3-3.13.18/lib/python3.13/ssl.py:387: ValueError
=============================== warnings summary ===============================
test/test_ssltransport.py::SingleTLSLayerTestCase::test_unwrap_existing_socket
  /nix/store/hhghpcd75a1rss84v2qsg5vmgsw3d1xq-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/threadexception.py:74: ResourceWarning: unclosed <socket.socket fd=14, family=2, type=1, proto=0, laddr=('127.0.0.1', 37501)>
    del errors, meta, hook_error
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

test/with_dummyserver/asynchronous/test_connectionpool.py::TestConnectionPool::test_lazy_load_twice
  /nix/store/9qkpw9669q6w9nl6bmh2k35nq76i52nf-python3-3.13.18/lib/python3.13/asyncio/events.py:36: ResourceWarning: unclosed <socket.socket fd=26, family=2, type=1, proto=6, laddr=('127.0.0.1', 44014), raddr=('127.0.0.1', 33149)>
    def __init__(self, callback, args, loop, context=None):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

test/with_dummyserver/asynchronous/test_connectionpool.py::TestConnectionPool::test_lazy_load_twice
  /nix/store/9qkpw9669q6w9nl6bmh2k35nq76i52nf-python3-3.13.18/lib/python3.13/asyncio/selector_events.py:875: ResourceWarning: unclosed transport <_SelectorSocketTransport fd=26>
    _warn(f"unclosed transport {self!r}", ResourceWarning, source=self)
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

test/with_dummyserver/test_socketlevel.py::TestSSL::test_requesting_large_resources_via_ssl[True-None]
  /nix/store/vbvfzcvdq2h1wpmv0h9wb4nqzry5q496-python3.13-h11-0.16.0/lib/python3.13/site-packages/h11/_state.py:319: ResourceWarning: unclosed <urllib3_future.util.connection._with_attr_sock fd=21, family=2, type=1, proto=6, laddr=('127.0.0.1', 40694), raddr=('127.0.0.1', 42089)>
    start_states = dict(self.states)
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_async_response.py::TestAsyncResponse::test_chunked_decoding_gzip_swallow_garbage - zlib.error: Error -3 while decompressing data: incorrect header check
FAILED test/test_response.py::TestResponse::test_chunked_decoding_gzip_swallow_garbage - zlib.error: Error -3 while decompressing data: incorrect header check
FAILED test/test_ssltransport.py::SingleTLSLayerTestCase::test_start_closed_socket - ValueError: check_hostname requires server_hostname
= 3 failed, 1990 passed, 1355 skipped, 18 deselected, 4 warnings in 82.40s (0:01:22) =

```
### Additional context

Seems to be similar to this: https://github.com/NixOS/nixpkgs/issues/582188

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.4-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/x0ag6np5wri37aiyzqaq676wnwfm52wx-nixpkgs/nixpkgs`
```
### Notify maintainers

@dotlambda

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/588777
