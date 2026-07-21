From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.epc: migrate to pyproject
Date: Tue, 21 Jul 2026 00:52:07 +0000
Message-ID: <543991.c5028945939@nixpkgs.nixlore.dev>
In-Reply-To: <543991@nixpkgs.nixlore.dev>
References: <543991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543991#issuecomment-5028945939
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543991`
Commit: `c329625867fc75a8fd9120c1d657c8ea2237c508`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.epc
- python314Packages.epc

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.epc
- python314Packages.epc

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.epc
- python314Packages.epc

---

python313Packages.epc
<pre>&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/rry0klmcnwx2jg493w5li2p7i8q8zpdp-python3-3.13.14/lib/python3.13/socketserver.py:478: gaierror
_______________ TestEPCServerRequestHandling.test_log_traceback ________________

self = &lt;epc.tests.test_server.TestEPCServerRequestHandling testMethod=test_log_traceback&gt;

    def setUp(self):
        # See: http://stackoverflow.com/questions/7720953
        ThreadingEPCServer.allow_reuse_address = True
&gt;       self.server = ThreadingEPCServer((&#x27;localhost&#x27;, 0))
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

epc/tests/test_server.py:62:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
epc/server.py:171: in __init__
    EPCServer.__init__(self, *args, **kwds)
epc/server.py:120: in __init__
    SocketServer.TCPServer</pre>

python314Packages.epc
<pre>FAILED epc/tests/test_server.py::TestEPCServerRequestHandling::test_invalid_sexp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerRequestHandling::test_log_traceback - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerRequestHandling::test_methods - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerRequestHandling::test_no_such_method - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerRequestHandling::test_return_caller_unkown - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerRequestHandling::test_return_error_caller_unkown - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerRequestHandling::test_unicode_message - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerCallClient::test_call_client_dummy_method - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerCallClient::test_call_client_epc_error - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerCallClient::test_call_client_methods_info - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerCallClient::test_call_client_return_error - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerCallClient::test_dont_send_epc_error_back - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerCallClient::test_dont_send_return_error_back - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerCallClient::test_invalid_epc_error_not_enough_arguments - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerCallClient::test_invalid_epc_error_too_many_arguments - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerCallClient::test_invalid_return_error_not_enough_arguments - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerCallClient::test_invalid_return_error_too_many_arguments - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerCallClient::test_invalid_return_not_enough_arguments - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED epc/tests/test_server.py::TestEPCServerCallClient::test_invalid_return_too_many_arguments - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
======================== 26 failed, 24 passed in 0.30s =========================</pre>
