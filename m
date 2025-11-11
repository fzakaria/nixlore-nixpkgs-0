From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] python312Packages.libtmux: 0.46.1 -> 0.46.2
Date: Tue, 11 Nov 2025 17:53:05 +0000
Message-ID: <460720.c3518073036@nixpkgs.nixlore.dev>
In-Reply-To: <460720@nixpkgs.nixlore.dev>
References: <460720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460720#issuecomment-3518073036
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460720`
Commit: [`b82c34c0c4c6837268ca8e10254dd2f53718897a`](https://github.com/NixOS/nixpkgs/commit/b82c34c0c4c6837268ca8e10254dd2f53718897a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b82c34c0c4c6837268ca8e10254dd2f53718897a..pull/460720/head))
Merge: [`ab215f557ddc29ffa3221a9fbfe6bc3e75e6739a`](https://github.com/NixOS/nixpkgs/commit/ab215f557ddc29ffa3221a9fbfe6bc3e75e6739a)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/19273788124

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist

  :white_check_mark: 10 packages built:

- arsenal
- arsenal.dist
- python312Packages.libtmux
- python312Packages.libtmux.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python313Packages.libtmux
- python313Packages.libtmux.dist
- tmuxp
- tmuxp.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist

  :white_check_mark: 10 packages built:

- arsenal
- arsenal.dist
- python312Packages.libtmux
- python312Packages.libtmux.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python313Packages.libtmux
- python313Packages.libtmux.dist
- tmuxp
- tmuxp.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist

  :white_check_mark: 8 packages built:

- arsenal
- arsenal.dist
- python312Packages.libtmux
- python312Packages.libtmux.dist
- python313Packages.libtmux
- python313Packages.libtmux.dist
- tmuxp
- tmuxp.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- arsenal
- arsenal.dist
- python312Packages.libtmux
- python312Packages.libtmux.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python313Packages.libtmux
- python313Packages.libtmux.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- tmuxp
- tmuxp.dist

---

Error logs: `aarch64-darwin`

python312Packages.libtmux
<pre>tests/test_session.py ..........................s.s......                [ 85%]
tests/test_tmuxobject.py .....                                           [ 86%]
tests/test_version.py .................                                  [ 90%]
tests/test_window.py ..........................s..s......                [100%]

=================================== FAILURES ===================================
________________ test_new_window_with_environment[environment0] ________________
tests/legacy_api/test_session.py:296: in test_new_window_with_environment
    assert pane.capture_pane()[-2] == v
E   IndexError: list index out of range
        env        = &#x27;/nix/store/p4vankh3ay63rv5wmkyfqq85236n2kag-coreutils-9.7/bin/env&#x27;
        environment = {&#x27;ENV_VAR&#x27;: &#x27;window&#x27;}
        k          = &#x27;ENV_VAR&#x27;
        pane       = Pane(%2 Window(@2 2:window_with_environment, Session($1 libtmux_hrfg_tq1)))
        session    = Session($1 libtmux_hrfg_tq1)
        v          = &#x27;window&#x27;
        window     = Window(@2 2:window_with_environment, Session($1 libtmux_hrfg_tq1))
=========================== short test summary info ============================
FAILED tests/legacy_api/test_session.py::test_new_window_with_environment[environment0] - IndexError: list index out of range
== 1 failed, 390 passed, 6 skipped, 2 deselected, 8 rerun in 61.63s (0:01:01) ==</pre>

python313Packages.libtmux
<pre>        session    = Session($1 libtmux_0c_4gqwn)
________________ test_new_window_with_environment[environment1] ________________
tests/legacy_api/test_session.py:296: in test_new_window_with_environment
    assert pane.capture_pane()[-2] == v
E   AssertionError: assert &#x27;$ window_1&#x27; == &#x27;window_1&#x27;
E
E     - window_1
E     + $ window_1
E     ? ++
        env        = &#x27;/nix/store/p4vankh3ay63rv5wmkyfqq85236n2kag-coreutils-9.7/bin/env&#x27;
        environment = {&#x27;ENV_VAR_1&#x27;: &#x27;window_1&#x27;, &#x27;ENV_VAR_2&#x27;: &#x27;window_2&#x27;}
        k          = &#x27;ENV_VAR_1&#x27;
        pane       = Pane(%2 Window(@2 2:window_with_environment, Session($1 libtmux_14cr5gvd)))
        session    = Session($1 libtmux_14cr5gvd)
        v          = &#x27;window_1&#x27;
        window     = Window(@2 2:window_with_environment, Session($1 libtmux_14cr5gvd))
=========================== short test summary info ============================
FAILED tests/legacy_api/test_pane.py::test_capture_pane - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
FAILED tests/legacy_api/test_session.py::test_new_window_with_environment[environment1] - AssertionError: assert &#x27;$ window_1&#x27; == &#x27;window_1&#x27;
======= 2 failed, 389 passed, 6 skipped, 2 deselected, 7 rerun in 58.31s =======</pre>
