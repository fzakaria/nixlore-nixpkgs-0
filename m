From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] tmux: 3.5a -> 3.6a
Date: Sun, 07 Dec 2025 15:46:18 +0000
Message-ID: <468699.c3622339917@nixpkgs.nixlore.dev>
In-Reply-To: <468699@nixpkgs.nixlore.dev>
References: <468699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468699#issuecomment-3622339917
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468699`
Commit: [`e919b88f51eecba78c9c3d7ee89138e0892058c9`](https://github.com/NixOS/nixpkgs/commit/e919b88f51eecba78c9c3d7ee89138e0892058c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e919b88f51eecba78c9c3d7ee89138e0892058c9..pull/468699/head))
Merge: [`5340b5883b009f54580b139f36b872e980abe42a`](https://github.com/NixOS/nixpkgs/commit/5340b5883b009f54580b139f36b872e980abe42a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20006369037

---
### `x86_64-darwin` (sandbox = relaxed)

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
<pre>
=================================== FAILURES ===================================
_______________ test_new_window_with_environment[single_env_var] _______________
tests/test_session.py:346: in test_new_window_with_environment
    assert pane.capture_pane()[-2] == v
E   AssertionError: assert &#x27;echo $ENV_VAR&#x27; == &#x27;window&#x27;
E
E     - window
E     + echo $ENV_VAR
        env        = &#x27;/nix/store/f8q9yh6ry4pz5z1hf8sw0ah3gznqs8sr-coreutils-9.8/bin/env&#x27;
        environment = {&#x27;ENV_VAR&#x27;: &#x27;window&#x27;}
        k          = &#x27;ENV_VAR&#x27;
        pane       = Pane(%2 Window(@2 2:window_with_environment, Session($1 libtmux_tk_ocmvb)))
        session    = Session($1 libtmux_tk_ocmvb)
        test_id    = &#x27;single_env_var&#x27;
        v          = &#x27;window&#x27;
        window     = Window(@2 2:window_with_environment, Session($1 libtmux_tk_ocmvb))
=========================== short test summary info ============================
FAILED tests/test_session.py::test_new_window_with_environment[single_env_var] - AssertionError: assert &#x27;echo $ENV_VAR&#x27; == &#x27;window&#x27;
= 1 failed, 390 passed, 6 skipped, 2 deselected, 6 rerun in 204.17s (0:03:24) ==</pre>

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
        env        = &#x27;/nix/store/1swaqmkr1329q50ky497sps80p16fn95-coreutils-9.8/bin/env&#x27;
        pane       = Pane(%2 Window(@2 2:capture_pane, Session($1 libtmux_u37agw0v)))
        pane_contents = &#x27;&#x27;
        session    = Session($1 libtmux_u37agw0v)
=========================== short test summary info ============================
FAILED tests/legacy_api/test_pane.py::test_capture_pane - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
======= 1 failed, 390 passed, 6 skipped, 2 deselected, 2 rerun in 32.09s =======</pre>

python313Packages.libtmux
<pre>E
E     - $
        env        = &#x27;/nix/store/1swaqmkr1329q50ky497sps80p16fn95-coreutils-9.8/bin/env&#x27;
        pane       = Pane(%2 Window(@2 2:capture_pane, Session($1 libtmux_jwtka1g5)))
        pane_contents = &#x27;&#x27;
        session    = Session($1 libtmux_jwtka1g5)
______________________________ test_capture_pane _______________________________
tests/test_pane.py:81: in test_capture_pane
    assert pane_contents == &quot;$&quot;
E   AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
E
E     - $
        env        = &#x27;/nix/store/1swaqmkr1329q50ky497sps80p16fn95-coreutils-9.8/bin/env&#x27;
        pane       = Pane(%2 Window(@2 2:capture_pane, Session($1 libtmux_hz0jtlo4)))
        pane_contents = &#x27;&#x27;
        session    = Session($1 libtmux_hz0jtlo4)
=========================== short test summary info ============================
FAILED tests/legacy_api/test_pane.py::test_capture_pane - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
FAILED tests/test_pane.py::test_capture_pane - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
======= 2 failed, 389 passed, 6 skipped, 2 deselected, 5 rerun in 31.72s =======</pre>
