From: "robaki" <robaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yubioath-flutter : (not working) ModuleNotFoundError: No module named 'smartcard.pcsc.PCSCContext'
Date: Tue, 22 Jul 2025 10:39:28 +0000
Message-ID: <427416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427416
X-GitHub-Login: robaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When launching the yubico authenticator, it doesn't properly load the GUI, but is stuck (see the log message below).

This error doesn't occur in nixpkgs 25.05. The cause of the error is apparently some breaking change in python package `pyscard` (25.05 uses 2.2.1, unstable uses 2.2.2). This was reported on gentoo a few months ago: [gentoo bug](https://bugs.gentoo.org/953840)

### Steps to reproduce

install `yubioath-flutter` from the unstable channel and launch (wait a few seconds for the log message)

### Expected behaviour

GUI should load properly

### Screenshots

_No response_

### Relevant log output
```console
11:06:48.393 [helper] ERROR: Traceback (most recent call last):
11:06:48.394 [helper] ERROR:   File "/nix/store/pgdh8f9xcxa9a0vqy8vkkm0gpblfyr2y-yubioath-flutter-helper-7.2.2/bin/.authenticator-helper-wrapped", line 18, in <module>
11:06:48.394 [helper] ERROR:     from helper import run_rpc_pipes, run_rpc_socket
11:06:48.394 [helper] ERROR:   File "/nix/store/pgdh8f9xcxa9a0vqy8vkkm0gpblfyr2y-yubioath-flutter-helper-7.2.2/lib/python3.13/site-packages/helper/__init__.py", line 16, in <module>
11:06:48.394 [helper] ERROR:     from .device import RootNode
11:06:48.394 [helper] ERROR:   File "/nix/store/pgdh8f9xcxa9a0vqy8vkkm0gpblfyr2y-yubioath-flutter-helper-7.2.2/lib/python3.13/site-packages/helper/device.py", line 24, in <module>
11:06:48.394 [helper] ERROR:     from .fido import Ctap2Node
11:06:48.394 [helper] ERROR:   File "/nix/store/pgdh8f9xcxa9a0vqy8vkkm0gpblfyr2y-yubioath-flutter-helper-7.2.2/lib/python3.13/site-packages/helper/fido.py", line 29, in <module>
11:06:48.394 [helper] ERROR:     from fido2.pcsc import CtapPcscDevice
11:06:48.394 [helper] ERROR:   File "/nix/store/sknhcbxqwdv4c132xwwiddd3ncsqj0kz-python3.13-fido2-1.2.0/lib/python3.13/site-packages/fido2/pcsc.py", line 37, in <module>
11:06:48.394 [helper] ERROR:     from smartcard.pcsc.PCSCContext import PCSCContext
11:06:48.394 [helper] ERROR: ModuleNotFoundError: No module named 'smartcard.pcsc.PCSCContext'
11:06:59.254 [desktop.init] INFO: Copying log to clipboard (7.2.2)...
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.5, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@lukegb

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/427416
