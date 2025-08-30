From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-language-server: fix by relaxing lxlm dependency
Date: Sat, 30 Aug 2025 23:59:25 +0000
Message-ID: <438759.c3239614388@nixpkgs.nixlore.dev>
In-Reply-To: <438759@nixpkgs.nixlore.dev>
References: <438759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438759#issuecomment-3239614388
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438759`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17349996983

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- systemd-language-server
- systemd-language-server.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- systemd-language-server
- systemd-language-server.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- systemd-language-server
- systemd-language-server.dist

---

Error logs: `x86_64-darwin`

systemd-language-server
<pre>            with self._condition:
                if self._state in [CANCELLED, CANCELLED_AND_NOTIFIED]:
                    raise CancelledError()
                elif self._state == FINISHED:
                    return self.__get_result()

                self._condition.wait(timeout)

                if self._state in [CANCELLED, CANCELLED_AND_NOTIFIED]:
                    raise CancelledError()
                elif self._state == FINISHED:
                    return self.__get_result()
                else:
&gt;                   raise TimeoutError()
E                   TimeoutError

/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/concurrent/futures/_base.py:458: TimeoutError
=========================== short test summary info ============================
FAILED tests/test_server.py::test_hover[params0] - TimeoutError
========================= 1 failed, 9 passed in 9.64s ==========================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- systemd-language-server
- systemd-language-server.dist
