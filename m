From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.uvloop: fix riscv64-linux build
Date: Thu, 11 Jun 2026 15:44:51 +0000
Message-ID: <530770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530770
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix this issue :
```
tests/test_tcp.py ..........................................................Unexpected calls to loop.call_exception_handler():
[{'exception': SSLError(1, '[SSL] record layer failure (_ssl.c:2658)'),
  'message': 'Unhandled exception in client_connected_cb',
  'transport': <uvloop.loop._SSLProtocolTransport object at 0x3ff45eacc0>},
 {'exception': SSLError(1, '[SSL] record layer failure (_ssl.c:2658)'),
  'message': 'Unhandled exception in client_connected_cb',
  'transport': <uvloop.loop._SSLProtocolTransport object at 0x3ff4439600>},
 {'exception': IncompleteReadError('1015808 bytes read on a total of 1048576 expected bytes'),
  'message': 'Unhandled exception in client_connected_cb',
  'transport': <uvloop.loop._SSLProtocolTransport object at 0x3ff4439bc0>},
 {'exception': IncompleteReadError('0 bytes read on a total of 1048576 expected bytes'),
  'message': 'Unhandled exception in client_connected_cb',
  'transport': <uvloop.loop._SSLProtocolTransport object at 0x3ff443bec0>},
 {'exception': IncompleteReadError('0 bytes read on a total of 1048576 expected bytes'),
  'message': 'Unhandled exception in client_connected_cb',
  'transport': <uvloop.loop._SSLProtocolTransport object at 0x3ff44f46c0>},
 {'exception': IncompleteReadError('802816 bytes read on a total of 1048576 expected bytes'),
  'message': 'Unhandled exception in client_connected_cb',
  'transport': <uvloop.loop._SSLProtocolTransport object at 0x3ff44f4dc0>},
 {'exception': IncompleteReadError('1015808 bytes read on a total of 1048576 expected bytes'),
  'message': 'Unhandled exception in client_connected_cb',
  'transport': <uvloop.loop._SSLProtocolTransport object at 0x3ff443a340>},
 {'exception': IncompleteReadError('802816 bytes read on a total of 1048576 expected bytes'),
  'message': 'Unhandled exception in client_connected_cb',
  'transport': <uvloop.loop._SSLProtocolTransport object at 0x3ff44f54c0>},
 {'exception': IncompleteReadError('1015808 bytes read on a total of 1048576 expected bytes'),
  'message': 'Unhandled exception in client_connected_cb',
  'transport': <uvloop.loop._SSLProtocolTransport object at 0x3ff443a9c0>},
 {'exception': IncompleteReadError('1015808 bytes read on a total of 1048576 expected bytes'),
  'message': 'Unhandled exception in client_connected_cb',
  'transport': <uvloop.loop._SSLProtocolTransport object at 0x3ff443b080>},
 {'exception': IncompleteReadError('1015808 bytes read on a total of 1048576 expected bytes'),
  'message': 'Unhandled exception in client_connected_cb',
  'transport': <uvloop.loop._SSLProtocolTransport object at 0x3ff443b7c0>}]

```
```
=========================== short test summary info ============================
FAILED tests/test_tcp.py::Test_UV_TCPSSL::test_create_server_ssl_1 - ConnectionResetError: [Errno 104] Connection reset by peer
FAILED tests/test_tcp.py::Test_UV_TCPSSL::test_renegotiation - ssl.SSLError: [SSL] record layer failure (_ssl.c:2658)
FAILED tests/test_tcp.py::Test_UV_TCPSSL::test_shutdown_timeout - ConnectionResetError: [Errno 104] Connection reset by peer
FAILED tests/test_unix.py::Test_AIO_UnixSSL::test_create_unix_connection_ssl_1 - RuntimeError: Event loop stopped before Future completed.
ERROR tests/test_tcp.py::Test_UV_TCPSSL::test_create_server_ssl_1 - AssertionError: unexpected calls to loop.call_exception_handler()
ERROR tests/test_tcp.py::Test_UV_TCPSSL::test_shutdown_timeout - AssertionError: unexpected calls to loop.call_exception_handler()
= 4 failed, 410 passed, 32 skipped, 7 deselected, 69 warnings, 2 errors in 246.44s (0:04:06) =
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530770
base-commit: 3800ef6af4b7325ba29b3e80c720d508b421b3f8
