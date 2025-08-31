From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-language-server: fix by relaxing lxlm dependency
Date: Sun, 31 Aug 2025 00:01:06 +0000
Message-ID: <438759.c3239615124@nixpkgs.nixlore.dev>
In-Reply-To: <438759@nixpkgs.nixlore.dev>
References: <438759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438759#issuecomment-3239615124
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438759`
Commit: `ab9b029b263cba2dd302c9bd34c83f0c67a08e82`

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
### `x86_64-darwin`

  :x: 2 packages failed to build:

- systemd-language-server
- systemd-language-server.dist

---
### `aarch64-darwin`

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
>                   raise TimeoutError()
E                   TimeoutError

/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/concurrent/futures/_base.py:458: TimeoutError
=========================== short test summary info ============================
FAILED tests/test_server.py::test_hover[params0] - TimeoutError
========================= 1 failed, 9 passed in 13.20s =========================</pre>

---

Error logs: `aarch64-darwin`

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
>                   raise TimeoutError()
E                   TimeoutError

/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/concurrent/futures/_base.py:458: TimeoutError
=========================== short test summary info ============================
FAILED tests/test_server.py::test_hover[params0] - TimeoutError
========================= 1 failed, 9 passed in 4.59s ==========================</pre>
