From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] tmux: 3.5a -> 3.6a
Date: Sun, 07 Dec 2025 15:48:08 +0000
Message-ID: <468699.c3622344767@nixpkgs.nixlore.dev>
In-Reply-To: <468699@nixpkgs.nixlore.dev>
References: <468699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468699#issuecomment-3622344767
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468699`
Commit: [`e919b88f51eecba78c9c3d7ee89138e0892058c9`](https://github.com/NixOS/nixpkgs/commit/e919b88f51eecba78c9c3d7ee89138e0892058c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e919b88f51eecba78c9c3d7ee89138e0892058c9..pull/468699/head))
Merge: [`5340b5883b009f54580b139f36b872e980abe42a`](https://github.com/NixOS/nixpkgs/commit/5340b5883b009f54580b139f36b872e980abe42a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20006372527

---
### `x86_64-darwin` (sandbox = false)

  :x: 8 packages failed to build:

- arsenal
- arsenal.dist
- python313Packages.libtmux
- python313Packages.libtmux.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- tmuxp
- tmuxp.dist

  :white_check_mark: 14 packages built:

- byobu
- germinal
- hostmux
- overmind
- python312Packages.libtmux
- python312Packages.libtmux.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- tmux
- tmux-cssh
- tmux.man
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- wemux

---

Error logs: `x86_64-darwin`

python313Packages.libtmux
<pre>tests/test_server.py .............................                       [ 76%]
tests/test_session.py ..........................s.s......                [ 85%]
tests/test_tmuxobject.py .....                                           [ 86%]
tests/test_version.py .................                                  [ 90%]
tests/test_window.py ..........................s..s......                [100%]

=================================== FAILURES ===================================
______________________________ test_capture_pane _______________________________
tests/legacy_api/test_pane.py:89: in test_capture_pane
    assert pane_contents == &quot;$&quot;
E   AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
E
E     - $
        env        = &#x27;/nix/store/f8q9yh6ry4pz5z1hf8sw0ah3gznqs8sr-coreutils-9.8/bin/env&#x27;
        pane       = Pane(%2 Window(@2 2:capture_pane, Session($1 libtmux_ndkoq4il)))
        pane_contents = &#x27;&#x27;
        session    = Session($1 libtmux_ndkoq4il)
=========================== short test summary info ============================
FAILED tests/legacy_api/test_pane.py::test_capture_pane - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
= 1 failed, 390 passed, 6 skipped, 2 deselected, 3 rerun in 272.88s (0:04:32) ==</pre>

---
### `aarch64-darwin` (sandbox = false)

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

  :white_check_mark: 10 packages built:

- byobu
- germinal
- hostmux
- overmind
- tmux
- tmux-cssh
- tmux.man
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- wemux

---

Error logs: `aarch64-darwin`

python312Packages.libtmux
<pre>_____________ test_new_window_with_environment[multiple_env_vars] ______________
tests/test_session.py:346: in test_new_window_with_environment
    assert pane.capture_pane()[-2] == v
E   AssertionError: assert &#x27;$ window_1&#x27; == &#x27;window_1&#x27;
E
E     - window_1
E     + $ window_1
E     ? ++
        env        = &#x27;/nix/store/1swaqmkr1329q50ky497sps80p16fn95-coreutils-9.8/bin/env&#x27;
        environment = {&#x27;ENV_VAR_1&#x27;: &#x27;window_1&#x27;, &#x27;ENV_VAR_2&#x27;: &#x27;window_2&#x27;}
        k          = &#x27;ENV_VAR_1&#x27;
        pane       = Pane(%2 Window(@2 2:window_with_environment, Session($1 libtmux_67w9uklv)))
        session    = Session($1 libtmux_67w9uklv)
        test_id    = &#x27;multiple_env_vars&#x27;
        v          = &#x27;window_1&#x27;
        window     = Window(@2 2:window_with_environment, Session($1 libtmux_67w9uklv))
=========================== short test summary info ============================
FAILED tests/legacy_api/test_pane.py::test_capture_pane - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
FAILED tests/test_session.py::test_new_window_with_environment[multiple_env_vars] - AssertionError: assert &#x27;$ window_1&#x27; == &#x27;window_1&#x27;
======= 2 failed, 389 passed, 6 skipped, 2 deselected, 7 rerun in 45.36s =======</pre>

python313Packages.libtmux
<pre>        pane       = Pane(%2 Window(@2 2:capture_pane, Session($1 libtmux_0k2bavjx)))
        pane_contents = &#x27;&#x27;
        session    = Session($1 libtmux_0k2bavjx)
_______________ test_new_window_with_environment[single_env_var] _______________
tests/test_session.py:346: in test_new_window_with_environment
    assert pane.capture_pane()[-2] == v
           ^^^^^^^^^^^^^^^^^^^^^^^
E   IndexError: list index out of range
        env        = &#x27;/nix/store/1swaqmkr1329q50ky497sps80p16fn95-coreutils-9.8/bin/env&#x27;
        environment = {&#x27;ENV_VAR&#x27;: &#x27;window&#x27;}
        k          = &#x27;ENV_VAR&#x27;
        pane       = Pane(%2 Window(@2 2:window_with_environment, Session($1 libtmux_p9azikxb)))
        session    = Session($1 libtmux_p9azikxb)
        test_id    = &#x27;single_env_var&#x27;
        v          = &#x27;window&#x27;
        window     = Window(@2 2:window_with_environment, Session($1 libtmux_p9azikxb))
=========================== short test summary info ============================
FAILED tests/legacy_api/test_pane.py::test_capture_pane - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
FAILED tests/test_session.py::test_new_window_with_environment[single_env_var] - IndexError: list index out of range
======= 2 failed, 389 passed, 6 skipped, 2 deselected, 6 rerun in 45.50s =======</pre>
