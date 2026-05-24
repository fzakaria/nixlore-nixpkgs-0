From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httpx-auth: fix tests with pyjwt 2.11+
Date: Sun, 24 May 2026 03:39:47 +0000
Message-ID: <523521.c4527298390@nixpkgs.nixlore.dev>
In-Reply-To: <523521@nixpkgs.nixlore.dev>
References: <523521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523521#issuecomment-4527298390
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523521`
Commit: [`92bb21a2e8844d54e159b067872730ae53d5e73c`](https://github.com/NixOS/nixpkgs/commit/92bb21a2e8844d54e159b067872730ae53d5e73c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92bb21a2e8844d54e159b067872730ae53d5e73c..pull/523521/head))
Merge: [`c1cb198c0b184791150d4c70ce1e910e65d43f5f`](https://github.com/NixOS/nixpkgs/commit/c1cb198c0b184791150d4c70ce1e910e65d43f5f)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26350168503

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.httpx-auth
- python313Packages.httpx-auth.dist
- python314Packages.httpx-auth
- python314Packages.httpx-auth.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.httpx-auth
- python313Packages.httpx-auth.dist
- python314Packages.httpx-auth
- python314Packages.httpx-auth.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.httpx-auth
- python314Packages.httpx-auth.dist

  :white_check_mark: 2 packages built:

- python313Packages.httpx-auth
- python313Packages.httpx-auth.dist

---

Error logs: `x86_64-darwin`

python314Packages.httpx-auth
<pre>        May be overridden.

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
E       OSError: [Errno 48] Address already in use

/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/python3.14/socketserver.py:478: OSError
=========================== short test summary info ============================
FAILED tests/oauth2/implicit/test_oauth2_implicit_sync.py::test_oauth2_implicit_flow_token_can_be_requested_on_a_custom_server_port - OSError: [Errno 48] Address already in use
ERROR tests/oauth2/implicit/test_oauth2_implicit_sync.py::test_oauth2_implicit_flow_token_can_be_requested_on_a_custom_server_port - ExceptionGroup: errors while tearing down &lt;Function test_oauth2_implicit_fl...
============= 1 failed, 778 passed, 1 error in 2307.67s (0:38:27) ==============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.httpx-auth
- python313Packages.httpx-auth.dist

  :white_check_mark: 2 packages built:

- python314Packages.httpx-auth
- python314Packages.httpx-auth.dist

---

Error logs: `aarch64-darwin`

python313Packages.httpx-auth
<pre>        May be overridden.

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
E       OSError: [Errno 48] Address already in use

/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/socketserver.py:478: OSError
=========================== short test summary info ============================
FAILED tests/oauth2/implicit/test_oauth2_implicit_sync.py::test_oauth2_implicit_flow_token_can_be_requested_on_a_custom_server_port - OSError: [Errno 48] Address already in use
ERROR tests/oauth2/implicit/test_oauth2_implicit_sync.py::test_oauth2_implicit_flow_token_can_be_requested_on_a_custom_server_port - ExceptionGroup: errors while tearing down &lt;Function test_oauth2_implicit_fl...
============= 1 failed, 778 passed, 1 error in 2297.02s (0:38:17) ==============</pre>
