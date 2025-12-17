From: "manuelVo" <manuelVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.granian
Date: Wed, 17 Dec 2025 11:59:33 +0000
Message-ID: <471641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471641
X-GitHub-Login: manuelVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

1. invoke `nix-shell -p python312Packages.granian -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/c6f52ebd45e5925c188d1a20119978aa4ffd5ef6.tar.gz` (this is fixed to the latest stable build as of writing the bug report)
2. the build will fail in the testing stage of the build

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

Cannot check - hydra's search function is running into a timeout

### Relevant log output
```console
unpacking 'https://github.com/NixOS/nixpkgs/archive/c6f52ebd45e5925c188d1a20119978aa4ffd5ef6.tar.gz' into the Git cache...
this derivation will be built:
  /nix/store/mhy1kvr96gvflmaiy4qhskmh0j6w4drj-python3.12-granian-2.5.6.drv
building '/nix/store/mhy1kvr96gvflmaiy4qhskmh0j6w4drj-python3.12-granian-2.5.6.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Using versionCheckHook
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/v7vpnrsac3dxhdlhwc1kp8b58fy2ypxr-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_wsgi.py"
Running phase: patchPhase
applying patch /nix/store/bb8j8amjfvcra5nnxx0ia3mhxghkdfdl-no-alloc.patch
patching file Cargo.toml
patching file src/lib.rs
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/granian-2.5.6-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing maturinBuildHook
maturinBuildHook flags: --jobs=12 --offline --target x86_64-unknown-linux-gnu --manylinux off --strip --release --out /build/source/dist --interpreter python3.12
📦 Including license file `LICENSE`
🍹 Building a mixed python/rust project
🔗 Found pyo3 bindings
🐍 Found CPython 3.12 at /nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/bin/python3.12
📡 Using build options bindings from pyproject.toml
   Compiling libc v0.2.175
   Compiling cfg-if v1.0.3
   Compiling proc-macro2 v1.0.101
   Compiling unicode-ident v1.0.18
   Compiling typenum v1.18.0
   Compiling version_check v0.9.5
   Compiling autocfg v1.5.0
   Compiling target-lexicon v0.13.2
   Compiling python3-dll-a v0.2.14
   Compiling once_cell v1.21.3
   Compiling pin-project-lite v0.2.16
   Compiling subtle v2.6.1
   Compiling bytes v1.10.1
   Compiling parking_lot_core v0.9.11
   Compiling futures-core v0.3.31
   Compiling scopeguard v1.2.0
   Compiling smallvec v1.15.1
   Compiling futures-sink v0.3.31
   Compiling zeroize v1.8.1
   Compiling memchr v2.7.5
   Compiling generic-array v0.14.7
   Compiling futures-channel v0.3.31
   Compiling futures-task v0.3.31
   Compiling find-msvc-tools v0.1.0
   Compiling pin-utils v0.1.0
   Compiling lock_api v0.4.13
   Compiling slab v0.4.11
   Compiling shlex v1.3.0
   Compiling futures-io v0.3.31
   Compiling fnv v1.0.7
   Compiling cc v1.2.35
   Compiling itoa v1.0.15
   Compiling cpufeatures v0.2.17
   Compiling zerocopy v0.8.26
   Compiling getrandom v0.3.3
   Compiling httparse v1.10.1
   Compiling rustls-pki-types v1.12.0
   Compiling pyo3-build-config v0.25.1
   Compiling thiserror v2.0.16
   Compiling http v1.3.1
   Compiling quote v1.0.40
   Compiling untrusted v0.9.0
   Compiling memoffset v0.9.1
   Compiling syn v2.0.106
   Compiling signal-hook-registry v1.4.6
   Compiling socket2 v0.6.0
   Compiling parking_lot v0.12.4
   Compiling mio v1.0.4
   Compiling getrandom v0.2.16
   Compiling rand_core v0.9.3
   Compiling tracing-core v0.1.34
   Compiling rustls v0.23.31
   Compiling anyhow v1.0.99
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling block-padding v0.3.3
   Compiling hashbrown v0.15.5
   Compiling digest v0.10.7
   Compiling const-oid v0.9.6
   Compiling equivalent v1.0.2
   Compiling inout v0.1.4
   Compiling heck v0.5.0
   Compiling cipher v0.4.4
   Compiling ring v0.17.14
   Compiling tracing v0.1.41
   Compiling hmac v0.12.1
   Compiling sha2 v0.10.9
   Compiling der v0.7.10
   Compiling pbkdf2 v0.12.2
   Compiling http-body v1.0.1
   Compiling salsa20 v0.10.2
   Compiling unicase v2.8.1
   Compiling crossbeam-utils v0.8.21
   Compiling log v0.4.27
   Compiling atomic-waker v1.1.2
   Compiling scrypt v0.11.0
   Compiling mime_guess v2.0.5
   Compiling pyo3-macros-backend v0.25.1
   Compiling pyo3-ffi v0.25.1
   Compiling pyo3 v0.25.1
   Compiling indexmap v2.11.0
   Compiling cbc v0.1.2
   Compiling aes v0.8.4
   Compiling sha1 v0.10.6
   Compiling httpdate v1.0.3
   Compiling utf-8 v0.7.6
   Compiling indoc v2.0.6
   Compiling data-encoding v2.9.0
   Compiling unindent v0.2.4
   Compiling ppv-lite86 v0.2.21
   Compiling granian v2.5.6 (/build/source)
   Compiling arc-swap v1.7.1
   Compiling base64 v0.22.1
   Compiling either v1.15.0
   Compiling rand_chacha v0.9.0
   Compiling spki v0.7.3
   Compiling rand_core v0.6.4
   Compiling mime v0.3.17
   Compiling pem v3.0.5
   Compiling itertools v0.14.0
   Compiling http-body-util v0.1.3
   Compiling sysinfo v0.36.1
   Compiling pkcs5 v0.7.1
   Compiling rand v0.9.2
   Compiling crossbeam-channel v0.5.15
   Compiling rustls-pemfile v2.2.0
   Compiling encoding_rs v0.8.35
   Compiling percent-encoding v2.3.2
   Compiling pkcs8 v0.10.2
   Compiling futures-macro v0.3.31
   Compiling tokio-macros v2.5.0
   Compiling thiserror-impl v2.0.16
   Compiling tokio v1.47.1
   Compiling futures-util v0.3.31
   Compiling tungstenite v0.27.0
   Compiling pyo3-macros v0.25.1
   Compiling futures-executor v0.3.31
   Compiling futures v0.3.31
   Compiling tokio-util v0.7.16
   Compiling tokio-tungstenite v0.27.0
   Compiling tokio-stream v0.1.17
   Compiling h2 v0.4.12
   Compiling pyo3-log v0.12.4
   Compiling rustls-webpki v0.103.4
   Compiling hyper v1.7.0
   Compiling hyper-util v0.1.16
   Compiling tokio-rustls v0.26.2
   Compiling tls-listener v0.11.0
    Finished `release` profile [optimized] target(s) in 4m 05s
📦 Built wheel for CPython 3.12 to /build/source/dist/granian-2.5.6-cp312-cp312-linux_x86_64.whl
Finished maturinBuildHook
buildPhase completed in 4 minutes 6 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for granian-2.5.6-cp312-cp312-linux_x86_64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed granian-2.5.6-cp312-cp312-linux_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/8rh4y9ppmqihf0mh6k0nn004zxacfxhg-python3.12-granian-2.5.6
shrinking /nix/store/8rh4y9ppmqihf0mh6k0nn004zxacfxhg-python3.12-granian-2.5.6/lib/python3.12/site-packages/granian/_granian.cpython-312-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/8rh4y9ppmqihf0mh6k0nn004zxacfxhg-python3.12-granian-2.5.6...
patching script interpreter paths in /nix/store/8rh4y9ppmqihf0mh6k0nn004zxacfxhg-python3.12-granian-2.5.6
stripping (with command strip and flags -S -p) in  /nix/store/8rh4y9ppmqihf0mh6k0nn004zxacfxhg-python3.12-granian-2.5.6/lib /nix/store/8rh4y9ppmqihf0mh6k0nn004zxacfxhg-python3.12-granian-2.5.6/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/hlrgnjxbcbnqs957067h9swyqs4f7zcg-python3.12-granian-2.5.6-dist
checking for references to /build/ in /nix/store/hlrgnjxbcbnqs957067h9swyqs4f7zcg-python3.12-granian-2.5.6-dist...
patching script interpreter paths in /nix/store/hlrgnjxbcbnqs957067h9swyqs4f7zcg-python3.12-granian-2.5.6-dist
Rewriting #!/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/bin/python3.12 to #!/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12
wrapping `/nix/store/8rh4y9ppmqihf0mh6k0nn004zxacfxhg-python3.12-granian-2.5.6/bin/granian'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 2.5.6 in the output of the command /nix/store/8rh4y9ppmqihf0mh6k0nn004zxacfxhg-python3.12-granian-2.5.6/bin/granian --version
granian 2.5.6
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: granian
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest tests/
============================= test session starts ==============================
platform linux -- Python 3.12.12, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: asyncio-1.2.0, anyio-4.11.0
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 114 items                                                            

tests/test_asgi.py ..................                                    [ 15%]
tests/test_cli.py .............                                          [ 27%]
tests/test_embed.py .                                                    [ 28%]
tests/test_https.py ......FFFF.                                          [ 37%]
tests/test_rsgi.py ....ss......                                          [ 48%]
tests/test_static_files.py ........................                      [ 69%]
tests/test_sysmon.py .                                                   [ 70%]
tests/test_uds.py ............                                           [ 80%]
tests/test_ws.py ............                                            [ 91%]
tests/test_wsgi.py ....ss....                                            [100%]

=================================== FAILURES ===================================
____________________________ test_asgi_ws_scope[mt] ____________________________

asgi_server = functools.partial(<function _server at 0x7ffff65728e0>, 'asgi', 50939)
runtime_mode = 'mt'

    @pytest.mark.asyncio
    @pytest.mark.parametrize('runtime_mode', ['mt', 'st'])
    async def test_asgi_ws_scope(asgi_server, runtime_mode):
        ssl_context = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
        localhost_pem = pathlib.Path.cwd() / 'tests' / 'fixtures' / 'tls' / 'cert.pem'
        ssl_context.load_verify_locations(str(localhost_pem))
    
        async with asgi_server(runtime_mode, tls=True) as port:
>           async with websockets.connect(f'wss://localhost:{port}/ws_info?test=true', ssl=ssl_context) as ws:
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_https.py:30: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/3n3kvizpl8pzm0i5ij22waw3dj2qd50i-python3.12-websockets-15.0.1/lib/python3.12/site-packages/websockets/asyncio/client.py:587: in __aenter__
    return await self
           ^^^^^^^^^^
/nix/store/3n3kvizpl8pzm0i5ij22waw3dj2qd50i-python3.12-websockets-15.0.1/lib/python3.12/site-packages/websockets/asyncio/client.py:541: in __await_impl__
    self.connection = await self.create_connection()
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/3n3kvizpl8pzm0i5ij22waw3dj2qd50i-python3.12-websockets-15.0.1/lib/python3.12/site-packages/websockets/asyncio/client.py:467: in create_connection
    _, connection = await loop.create_connection(factory, **kwargs)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/base_events.py:1159: in create_connection
    transport, protocol = await self._create_connection_transport(
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/base_events.py:1192: in _create_connection_transport
    await waiter
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/sslproto.py:581: in _on_handshake_complete
    raise handshake_exc
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/sslproto.py:563: in _do_handshake
    self._sslobj.do_handshake()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <ssl.SSLObject object at 0x7ffff4b0d340>

    def do_handshake(self):
        """Start the SSL/TLS handshake."""
>       self._sslobj.do_handshake()
E       ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: certificate has expired (_ssl.c:1010)

/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/ssl.py:916: SSLCertVerificationError
----------------------------- Captured stdout call -----------------------------
[INFO] Starting granian (main PID: 2356)
[INFO] Listening at: https://127.0.0.1:50939
[INFO] Spawning worker-1 with PID: 2357
[INFO] Started worker-1
[INFO] TCP handshake failed with error: TlsAcceptError { error: Custom { kind: UnexpectedEof, error: "tls handshake eof" }, peer_addr: 127.0.0.1:32956 }
[INFO] TCP handshake failed with error: TlsAcceptError { error: Custom { kind: UnexpectedEof, error: "tls handshake eof" }, peer_addr: 127.0.0.1:32958 }
[INFO] Shutting down granian
[INFO] Stopping worker-1
----------------------------- Captured stderr call -----------------------------

thread '<unnamed>' (2360) panicked at library/core/src/panicking.rs:225:5:
panic in a function that cannot unwind
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
thread caused non-unwinding panic. aborting.
____________________________ test_asgi_ws_scope[st] ____________________________

asgi_server = functools.partial(<function _server at 0x7ffff65728e0>, 'asgi', 50841)
runtime_mode = 'st'

    @pytest.mark.asyncio
    @pytest.mark.parametrize('runtime_mode', ['mt', 'st'])
    async def test_asgi_ws_scope(asgi_server, runtime_mode):
        ssl_context = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
        localhost_pem = pathlib.Path.cwd() / 'tests' / 'fixtures' / 'tls' / 'cert.pem'
        ssl_context.load_verify_locations(str(localhost_pem))
    
        async with asgi_server(runtime_mode, tls=True) as port:
>           async with websockets.connect(f'wss://localhost:{port}/ws_info?test=true', ssl=ssl_context) as ws:
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_https.py:30: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/3n3kvizpl8pzm0i5ij22waw3dj2qd50i-python3.12-websockets-15.0.1/lib/python3.12/site-packages/websockets/asyncio/client.py:587: in __aenter__
    return await self
           ^^^^^^^^^^
/nix/store/3n3kvizpl8pzm0i5ij22waw3dj2qd50i-python3.12-websockets-15.0.1/lib/python3.12/site-packages/websockets/asyncio/client.py:541: in __await_impl__
    self.connection = await self.create_connection()
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/3n3kvizpl8pzm0i5ij22waw3dj2qd50i-python3.12-websockets-15.0.1/lib/python3.12/site-packages/websockets/asyncio/client.py:467: in create_connection
    _, connection = await loop.create_connection(factory, **kwargs)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/base_events.py:1159: in create_connection
    transport, protocol = await self._create_connection_transport(
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/base_events.py:1192: in _create_connection_transport
    await waiter
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/sslproto.py:581: in _on_handshake_complete
    raise handshake_exc
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/sslproto.py:563: in _do_handshake
    self._sslobj.do_handshake()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <ssl.SSLObject object at 0x7ffff49aeb40>

    def do_handshake(self):
        """Start the SSL/TLS handshake."""
>       self._sslobj.do_handshake()
E       ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: certificate has expired (_ssl.c:1010)

/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/ssl.py:916: SSLCertVerificationError
----------------------------- Captured stdout call -----------------------------
[INFO] Starting granian (main PID: 2363)
[INFO] Listening at: https://127.0.0.1:50841
[INFO] Spawning worker-1 with PID: 2364
[INFO] Started worker-1
[INFO] Started worker-1 runtime-1
[INFO] TCP handshake failed with error: TlsAcceptError { error: Custom { kind: UnexpectedEof, error: "tls handshake eof" }, peer_addr: 127.0.0.1:38496 }
[INFO] Shutting down granian
[INFO] TCP handshake failed with error: TlsAcceptError { error: Custom { kind: UnexpectedEof, error: "tls handshake eof" }, peer_addr: 127.0.0.1:38504 }
[INFO] Stopping worker-1
[INFO] Stopping worker-1 runtime-1
____________________________ test_rsgi_ws_scope[mt] ____________________________

rsgi_server = functools.partial(<function _server at 0x7ffff65728e0>, 'rsgi', 59645)
runtime_mode = 'mt'

    @pytest.mark.asyncio
    @pytest.mark.parametrize('runtime_mode', ['mt', 'st'])
    async def test_rsgi_ws_scope(rsgi_server, runtime_mode):
        ssl_context = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
        localhost_pem = pathlib.Path.cwd() / 'tests' / 'fixtures' / 'tls' / 'cert.pem'
        ssl_context.load_verify_locations(str(localhost_pem))
    
        async with rsgi_server(runtime_mode, tls=True) as port:
>           async with websockets.connect(f'wss://localhost:{port}/ws_info?test=true', ssl=ssl_context) as ws:
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_https.py:45: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/3n3kvizpl8pzm0i5ij22waw3dj2qd50i-python3.12-websockets-15.0.1/lib/python3.12/site-packages/websockets/asyncio/client.py:587: in __aenter__
    return await self
           ^^^^^^^^^^
/nix/store/3n3kvizpl8pzm0i5ij22waw3dj2qd50i-python3.12-websockets-15.0.1/lib/python3.12/site-packages/websockets/asyncio/client.py:541: in __await_impl__
    self.connection = await self.create_connection()
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/3n3kvizpl8pzm0i5ij22waw3dj2qd50i-python3.12-websockets-15.0.1/lib/python3.12/site-packages/websockets/asyncio/client.py:467: in create_connection
    _, connection = await loop.create_connection(factory, **kwargs)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/base_events.py:1159: in create_connection
    transport, protocol = await self._create_connection_transport(
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/base_events.py:1192: in _create_connection_transport
    await waiter
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/sslproto.py:581: in _on_handshake_complete
    raise handshake_exc
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/sslproto.py:563: in _do_handshake
    self._sslobj.do_handshake()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <ssl.SSLObject object at 0x7ffff49adc10>

    def do_handshake(self):
        """Start the SSL/TLS handshake."""
>       self._sslobj.do_handshake()
E       ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: certificate has expired (_ssl.c:1010)

/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/ssl.py:916: SSLCertVerificationError
----------------------------- Captured stdout call -----------------------------
[INFO] Starting granian (main PID: 2371)
[INFO] Listening at: https://127.0.0.1:59645
[INFO] Spawning worker-1 with PID: 2372
[INFO] Started worker-1
[INFO] TCP handshake failed with error: TlsAcceptError { error: Custom { kind: UnexpectedEof, error: "tls handshake eof" }, peer_addr: 127.0.0.1:59430 }
[INFO] TCP handshake failed with error: TlsAcceptError { error: Custom { kind: UnexpectedEof, error: "tls handshake eof" }, peer_addr: 127.0.0.1:59440 }
[INFO] Shutting down granian
[INFO] Stopping worker-1
----------------------------- Captured stderr call -----------------------------

thread '<unnamed>' (2375) panicked at library/core/src/panicking.rs:225:5:
panic in a function that cannot unwind
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
thread caused non-unwinding panic. aborting.
____________________________ test_rsgi_ws_scope[st] ____________________________

rsgi_server = functools.partial(<function _server at 0x7ffff65728e0>, 'rsgi', 58879)
runtime_mode = 'st'

    @pytest.mark.asyncio
    @pytest.mark.parametrize('runtime_mode', ['mt', 'st'])
    async def test_rsgi_ws_scope(rsgi_server, runtime_mode):
        ssl_context = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
        localhost_pem = pathlib.Path.cwd() / 'tests' / 'fixtures' / 'tls' / 'cert.pem'
        ssl_context.load_verify_locations(str(localhost_pem))
    
        async with rsgi_server(runtime_mode, tls=True) as port:
>           async with websockets.connect(f'wss://localhost:{port}/ws_info?test=true', ssl=ssl_context) as ws:
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_https.py:45: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/3n3kvizpl8pzm0i5ij22waw3dj2qd50i-python3.12-websockets-15.0.1/lib/python3.12/site-packages/websockets/asyncio/client.py:587: in __aenter__
    return await self
           ^^^^^^^^^^
/nix/store/3n3kvizpl8pzm0i5ij22waw3dj2qd50i-python3.12-websockets-15.0.1/lib/python3.12/site-packages/websockets/asyncio/client.py:541: in __await_impl__
    self.connection = await self.create_connection()
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/3n3kvizpl8pzm0i5ij22waw3dj2qd50i-python3.12-websockets-15.0.1/lib/python3.12/site-packages/websockets/asyncio/client.py:467: in create_connection
    _, connection = await loop.create_connection(factory, **kwargs)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/base_events.py:1159: in create_connection
    transport, protocol = await self._create_connection_transport(
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/base_events.py:1192: in _create_connection_transport
    await waiter
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/sslproto.py:581: in _on_handshake_complete
    raise handshake_exc
/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/asyncio/sslproto.py:563: in _do_handshake
    self._sslobj.do_handshake()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <ssl.SSLObject object at 0x7ffff49f96d0>

    def do_handshake(self):
        """Start the SSL/TLS handshake."""
>       self._sslobj.do_handshake()
E       ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: certificate has expired (_ssl.c:1010)

/nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/ssl.py:916: SSLCertVerificationError
----------------------------- Captured stdout call -----------------------------
[INFO] Starting granian (main PID: 2378)
[INFO] Listening at: https://127.0.0.1:58879
[INFO] Spawning worker-1 with PID: 2379
[INFO] Started worker-1
[INFO] Started worker-1 runtime-1
[INFO] TCP handshake failed with error: TlsAcceptError { error: Custom { kind: UnexpectedEof, error: "tls handshake eof" }, peer_addr: 127.0.0.1:36964 }
[INFO] TCP handshake failed with error: TlsAcceptError { error: Custom { kind: UnexpectedEof, error: "tls handshake eof" }, peer_addr: 127.0.0.1:36968 }
[INFO] Shutting down granian
[INFO] Stopping worker-1
[INFO] Stopping worker-1 runtime-1
=========================== short test summary info ============================
FAILED tests/test_https.py::test_asgi_ws_scope[mt] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED tests/test_https.py::test_asgi_ws_scope[st] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED tests/test_https.py::test_rsgi_ws_scope[mt] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED tests/test_https.py::test_rsgi_ws_scope[st] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
============= 4 failed, 106 passed, 4 skipped in 158.45s (0:02:38) =============
error: Cannot build '/nix/store/mhy1kvr96gvflmaiy4qhskmh0j6w4drj-python3.12-granian-2.5.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8rh4y9ppmqihf0mh6k0nn004zxacfxhg-python3.12-granian-2.5.6
         /nix/store/hlrgnjxbcbnqs957067h9swyqs4f7zcg-python3.12-granian-2.5.6-dist
       Last 25 log lines:
       > self = <ssl.SSLObject object at 0x7ffff49f96d0>
       >
       >     def do_handshake(self):
       >         """Start the SSL/TLS handshake."""
       > >       self._sslobj.do_handshake()
       > E       ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: certificate has expired (_ssl.c:1010)
       >
       > /nix/store/n34ywginm00ql3l97zxcr7zk3kq6z9v3-python3-3.12.12/lib/python3.12/ssl.py:916: SSLCertVerificationError
       > ----------------------------- Captured stdout call -----------------------------
       > [INFO] Starting granian (main PID: 2378)
       > [INFO] Listening at: https://127.0.0.1:58879
       > [INFO] Spawning worker-1 with PID: 2379
       > [INFO] Started worker-1
       > [INFO] Started worker-1 runtime-1
       > [INFO] TCP handshake failed with error: TlsAcceptError { error: Custom { kind: UnexpectedEof, error: "tls handshake eof" }, peer_addr: 127.0.0.1:36964 }
       > [INFO] TCP handshake failed with error: TlsAcceptError { error: Custom { kind: UnexpectedEof, error: "tls handshake eof" }, peer_addr: 127.0.0.1:36968 }
       > [INFO] Shutting down granian
       > [INFO] Stopping worker-1
       > [INFO] Stopping worker-1 runtime-1
       > =========================== short test summary info ============================
       > FAILED tests/test_https.py::test_asgi_ws_scope[mt] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
       > FAILED tests/test_https.py::test_asgi_ws_scope[st] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
       > FAILED tests/test_https.py::test_rsgi_ws_scope[mt] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
       > FAILED tests/test_https.py::test_rsgi_ws_scope[st] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
       > ============= 4 failed, 106 passed, 4 skipped in 158.45s (0:02:38) =============
       For full logs, run:
         nix log /nix/store/mhy1kvr96gvflmaiy4qhskmh0j6w4drj-python3.12-granian-2.5.6.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7-zen1-1-zen, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.13.2) 2.32.4`
 - nixpkgs: `/nix/store/sxx303my1hxx6zrbcrpwgjgvp9n1gd8v-source`

### Notify maintainers

@lucastso10 @pbsds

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471641
