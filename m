From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-tds: fix build by skipping live-server tests
Date: Sun, 10 May 2026 07:06:40 +0000
Message-ID: <518604.c4414690171@nixpkgs.nixlore.dev>
In-Reply-To: <518604@nixpkgs.nixlore.dev>
References: <518604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518604#issuecomment-4414690171
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518604`
Commit: [`23fadff3a70a85aeec697f6a08f12cb50f1fbe3c`](https://github.com/NixOS/nixpkgs/commit/23fadff3a70a85aeec697f6a08f12cb50f1fbe3c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23fadff3a70a85aeec697f6a08f12cb50f1fbe3c..pull/518604/head))
Merge: [`9989d2e3deb118fe5d2caeac5c4401346d54d761`](https://github.com/NixOS/nixpkgs/commit/9989d2e3deb118fe5d2caeac5c4401346d54d761)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25622351507

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.python-tds
- python313Packages.python-tds.dist
- python314Packages.python-tds
- python314Packages.python-tds.dist
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.python-tds
- python313Packages.python-tds.dist
- python314Packages.python-tds
- python314Packages.python-tds.dist
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.python-tds
- python313Packages.python-tds.dist
- python314Packages.python-tds
- python314Packages.python-tds.dist

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---

Error logs: `x86_64-darwin`

python313Packages.python-tds
<pre>
        May be overridden.

        &quot;&quot;&quot;
        if self.allow_reuse_address and hasattr(socket, &quot;SO_REUSEADDR&quot;):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        # Since Linux 6.12.9, SO_REUSEPORT is not allowed
        # on other address families than AF_INET/AF_INET6.
        if (
            self.allow_reuse_port and hasattr(socket, &quot;SO_REUSEPORT&quot;)
            and self.address_family in (socket.AF_INET, socket.AF_INET6)
        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/mgd8qy2z9xj5y7lkrfw1zw2l6adanc1d-python3-3.13.12/lib/python3.13/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit_test.py::test_client_use_old_tds_version - PermissionError: [Errno 1] Operation not permitted
=========== 1 failed, 50 passed, 76 skipped, 10 deselected in 0.89s ============</pre>

python314Packages.python-tds
<pre>
        May be overridden.

        &quot;&quot;&quot;
        if self.allow_reuse_address and hasattr(socket, &quot;SO_REUSEADDR&quot;):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        # Since Linux 6.12.9, SO_REUSEPORT is not allowed
        # on other address families than AF_INET/AF_INET6.
        if (
            self.allow_reuse_port and hasattr(socket, &quot;SO_REUSEPORT&quot;)
            and self.address_family in (socket.AF_INET, socket.AF_INET6)
        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/9fbffrjs4wd3cy9ami06bdzvdh2fzkgk-python3-3.14.3/lib/python3.14/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit_test.py::test_client_use_old_tds_version - PermissionError: [Errno 1] Operation not permitted
=========== 1 failed, 50 passed, 76 skipped, 10 deselected in 0.84s ============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.python-tds
- python313Packages.python-tds.dist
- python314Packages.python-tds
- python314Packages.python-tds.dist

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---

Error logs: `aarch64-darwin`

python313Packages.python-tds
<pre>
        May be overridden.

        &quot;&quot;&quot;
        if self.allow_reuse_address and hasattr(socket, &quot;SO_REUSEADDR&quot;):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        # Since Linux 6.12.9, SO_REUSEPORT is not allowed
        # on other address families than AF_INET/AF_INET6.
        if (
            self.allow_reuse_port and hasattr(socket, &quot;SO_REUSEPORT&quot;)
            and self.address_family in (socket.AF_INET, socket.AF_INET6)
        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/lib/python3.13/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit_test.py::test_client_use_old_tds_version - PermissionError: [Errno 1] Operation not permitted
=========== 1 failed, 50 passed, 76 skipped, 10 deselected in 0.66s ============</pre>

python314Packages.python-tds
<pre>
        May be overridden.

        &quot;&quot;&quot;
        if self.allow_reuse_address and hasattr(socket, &quot;SO_REUSEADDR&quot;):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        # Since Linux 6.12.9, SO_REUSEPORT is not allowed
        # on other address families than AF_INET/AF_INET6.
        if (
            self.allow_reuse_port and hasattr(socket, &quot;SO_REUSEPORT&quot;)
            and self.address_family in (socket.AF_INET, socket.AF_INET6)
        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/lib/python3.14/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit_test.py::test_client_use_old_tds_version - PermissionError: [Errno 1] Operation not permitted
=========== 1 failed, 50 passed, 76 skipped, 10 deselected in 0.35s ============</pre>
