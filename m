From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sipyco: add openssl to nativeCheckInputs
Date: Mon, 18 May 2026 10:47:23 +0000
Message-ID: <521523.c4476902118@nixpkgs.nixlore.dev>
In-Reply-To: <521523@nixpkgs.nixlore.dev>
References: <521523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521523#issuecomment-4476902118
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521523`
Commit: [`fc4b2ce5a342f942f3591a709b2ace789e09703c`](https://github.com/NixOS/nixpkgs/commit/fc4b2ce5a342f942f3591a709b2ace789e09703c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc4b2ce5a342f942f3591a709b2ace789e09703c..pull/521523/head))
Merge: [`ad4b6730e273ba7f44110cdfc88889eee66958d5`](https://github.com/NixOS/nixpkgs/commit/ad4b6730e273ba7f44110cdfc88889eee66958d5)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26028368462

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.sipyco
- python313Packages.sipyco.dist
- python314Packages.sipyco
- python314Packages.sipyco.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.sipyco
- python313Packages.sipyco.dist
- python314Packages.sipyco
- python314Packages.sipyco.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.sipyco
- python313Packages.sipyco.dist
- python314Packages.sipyco
- python314Packages.sipyco.dist

---

Error logs: `x86_64-darwin`

python313Packages.sipyco
<pre>            with self.assertRaises(AttributeError):
                remote.non_existing_method
            if die_using_sys_exit:
                # If the server dies and just drops the connection, we
                # expect a client-side error due to lack of data.
                with self.assertRaises(EOFError):
                    remote.raise_sys_exit()
            else:
                remote.terminate()
        finally:
&gt;           remote.close_rpc()
            ^^^^^^
E           UnboundLocalError: cannot access local variable &#x27;remote&#x27; where it is not associated with a value

sipyco/test/test_pc_rpc.py:74: UnboundLocalError
=========================== short test summary info ============================
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_asyncio_echo - ConnectionResetError: [Errno 54] Connection reset by peer
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_asyncio_echo_autotarget - AttributeError
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_blocking_echo_autotarget - UnboundLocalError: cannot access local variable &#x27;remote&#x27; where it is not as...
=================== 3 failed, 35 passed in 75.32s (0:01:15) ====================</pre>

python314Packages.sipyco
<pre>...+..+...+.+.....+.......+.....+...+.+...+........+.........+++++++++++++++++++++++++++++++++++++++*.+.....+......+.+...........+...+......+....+..+............+..........+......+.....+....+..+...............+....+......+......+.....+++++++++++++++++++++++++++++++++++++++*..+....+..+....+........................+........+....+.....+....+...........+.+..+............+...+.+......+......+..+.+..+....+......+..+......+.......+..+.+..+............+...+...+.+...+........+.........+.............+.....+.+.....+.........+.+..+....+......+...............+..+...+...+.+...+..+...+.......+......+........+....+........+.......+............+.....................+...+......+.....+......+.......+...+........+......+.+.....+.............+.........+........+............+.+.....+.........+......+......+.+..+......+....+.....+...+....+.....+.........+.......+....................+...+.........+.+......+.....+...+.+.....+..........+...........+......+.........+......+...+....+...+...+......+...+........+...+....+......+..+....+.........+.....+.+......+.....+..........+.....+...+....+...+........+.........+.+..............+...+....+...+......+...........+...............+.+...+..+....+...+...............+......+.....+......+.+...+...............+..+...+....+.....+......+......................+..+.......+........................+..............+.+......+.....+....+.....+....+........+....+...+...+..............+...+...+...+....+..+...................+..+...+....+...+..+.+......+...............+........+...+....+...+...+...+......+.........+..+...+.+........+......+.+...........+..........+..............+...+.+..+...+..........+..+...+.+...+.....++++++
-----
......+...............+...+...+.....+.+.....+...+...............+...+...+......+.............+++++++++++++++++++++++++++++++++++++++*...+...+...+.................+.........+...+...+............+..........+.................+++++++++++++++++++++++++++++++++++++++*.+.........+..........+..+.+...............+...++++++
....+..+++++++++++++++++++++++++++++++++++++++*......+..+....+......+...+..+..........+......+.....+...+.......+...+.....+......+.+...+..+...+....+..+..........+......+............+++++++++++++++++++++++++++++++++++++++*........+.......+......+...+.....+....+..+.........+....+...+........+......+...+.+..+.......+........+.......+.....+.+.....+....+..+.........+...............+......+...............+.+....................+.........+....+..+...+.+...+...+........................+......+...+.....+......+.+.....+...+.+...+...........+....+...+............+..+...+...............+.+..+.........++++++
-----
=========================== short test summary info ============================
FAILED sipyco/test/test_broadcast.py::BroadcastCase::test_broadcast_ssl - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
FAILED sipyco/test/test_logging.py::LoggingCase::test_logging - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
FAILED sipyco/test/test_logging.py::LoggingCase::test_logging_ssl - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_asyncio_echo_ssl - AttributeError
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_asyncio_echo_ssl_invalid_certs - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_blocking_echo - EOFError: Connection closed before a full line was received.
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_blocking_echo_autotarget - EOFError: Connection closed before a full line was received.
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_blocking_echo_ssl - EOFError: Connection closed before a full line was received.
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_blocking_echo_ssl_invalid_certs - ssl.SSLEOFError: [SSL: UNEXPECTED_EOF_WHILE_READING] EOF occurred in violat...
FAILED sipyco/test/test_rpctool.py::TestRPCTool::test_rpc - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
FAILED sipyco/test/test_rpctool.py::TestRPCTool::test_rpc_ssl - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
FAILED sipyco/test/test_sync_struct.py::SyncStructCase::test_recv - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
FAILED sipyco/test/test_sync_struct.py::SyncStructCase::test_recv_ssl - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
======================== 13 failed, 25 passed in 40.61s ========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.sipyco
- python314Packages.sipyco.dist

  :white_check_mark: 2 packages built:

- python313Packages.sipyco
- python313Packages.sipyco.dist

---

Error logs: `aarch64-darwin`

python314Packages.sipyco
<pre>-----
=========================== short test summary info ============================
FAILED sipyco/test/test_broadcast.py::BroadcastCase::test_broadcast - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
FAILED sipyco/test/test_broadcast.py::BroadcastCase::test_broadcast_ssl - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
FAILED sipyco/test/test_logging.py::LoggingCase::test_logging - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
FAILED sipyco/test/test_logging.py::LoggingCase::test_logging_ssl - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_asyncio_echo - EOFError: Connection closed unexpectedly
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_asyncio_echo_autotarget - EOFError: Connection closed unexpectedly
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_asyncio_echo_ssl - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_asyncio_echo_ssl_invalid_certs - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_blocking_echo - EOFError: Connection closed before a full line was received.
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_blocking_echo_autotarget - EOFError: Connection closed before a full line was received.
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_blocking_echo_ssl - EOFError: Connection closed before a full line was received.
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_blocking_echo_ssl_invalid_certs - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED sipyco/test/test_pc_rpc.py::RPCCase::test_sys_exit - EOFError: Connection closed before a full line was received.
FAILED sipyco/test/test_rpctool.py::TestRPCTool::test_rpc - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
FAILED sipyco/test/test_rpctool.py::TestRPCTool::test_rpc_ssl - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
FAILED sipyco/test/test_sync_struct.py::SyncStructCase::test_recv - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
FAILED sipyco/test/test_sync_struct.py::SyncStructCase::test_recv_ssl - OSError: [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7777,...
======================== 17 failed, 21 passed in 4.27s =========================</pre>
