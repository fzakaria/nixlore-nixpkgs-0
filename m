From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{crocoddyl,aligator}: enable __darwinAllowLocalNetworking to fix build without sandbox
Date: Fri, 12 Dec 2025 13:44:02 +0000
Message-ID: <470136.c3646540787@nixpkgs.nixlore.dev>
In-Reply-To: <470136@nixpkgs.nixlore.dev>
References: <470136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470136#issuecomment-3646540787
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470136`
Commit: `a053a2e3ebb01d337651dedd99ec01e875ef8e21`

---
### `x86_64-darwin`

  :x: 7 packages failed to build:

- python312Packages.aligator
- python312Packages.aligator.doc
- python312Packages.crocoddyl
- python312Packages.crocoddyl.doc
- python312Packages.mim-solvers
- python313Packages.aligator
- python313Packages.aligator.doc

  :white_check_mark: 3 packages built:

- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.mim-solvers

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.aligator
- python312Packages.aligator.doc
- python313Packages.aligator
- python313Packages.aligator.doc

  :white_check_mark: 6 packages built:

- python312Packages.crocoddyl
- python312Packages.crocoddyl.doc
- python312Packages.mim-solvers
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.mim-solvers

---

Error logs: `x86_64-darwin`

python313Packages.aligator
<pre>&gt;       _macosx.FigureManager.set_icon(icon_path)
E       RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]

/nix/store/cmj0rycpx8327bc7gmbgnzgq3y5wqyqy-python3.13-matplotlib-3.10.5/lib/python3.13/site-packages/matplotlib/backends/backend_macosx.py:155: RuntimeError
=========================== short test summary info ============================
ERROR ../../../tests/python/test_rollout.py::test_euler - RuntimeError: *** -...
ERROR ../../../tests/python/test_rollout.py::test_rk2 - RuntimeError: *** -[_...
ERROR ../../../tests/python/test_rollout.py::test_midpoint - RuntimeError: **...
============================== 3 errors in 0.79s ===============================

17/17 Test #15: aligator-test-py-mpc .....................   Passed    5.26 sec

94% tests passed, 1 tests failed out of 17

Total Test time (real) =  14.14 sec

The following tests FAILED:
	 16 - aligator-test-py-rollout (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---

Error logs: `aarch64-darwin`

python312Packages.aligator
<pre>E       RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]

/nix/store/sr7fnm4xp5fr856yh7i2jifxah42aaps-python3.12-matplotlib-3.10.5/lib/python3.12/site-packages/matplotlib/backends/backend_macosx.py:155: RuntimeError
=========================== short test summary info ============================
ERROR ../../../tests/python/test_rollout.py::test_euler - RuntimeError: *** -...
ERROR ../../../tests/python/test_rollout.py::test_rk2 - RuntimeError: *** -[_...
ERROR ../../../tests/python/test_rollout.py::test_midpoint - RuntimeError: **...
============================== 3 errors in 0.71s ===============================

16/17 Test #17: aligator-test-py-solver ..................   Passed    1.33 sec
17/17 Test #15: aligator-test-py-mpc .....................   Passed    5.25 sec

94% tests passed, 1 tests failed out of 17

Total Test time (real) =  13.71 sec

The following tests FAILED:
	 16 - aligator-test-py-rollout (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

python313Packages.aligator
<pre>&gt;       _macosx.FigureManager.set_icon(icon_path)
E       RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]

/nix/store/6gkgklj8bddkkfxd4vlq0qqmb29xxq2j-python3.13-matplotlib-3.10.5/lib/python3.13/site-packages/matplotlib/backends/backend_macosx.py:155: RuntimeError
=========================== short test summary info ============================
ERROR ../../../tests/python/test_rollout.py::test_euler - RuntimeError: *** -...
ERROR ../../../tests/python/test_rollout.py::test_rk2 - RuntimeError: *** -[_...
ERROR ../../../tests/python/test_rollout.py::test_midpoint - RuntimeError: **...
============================== 3 errors in 0.84s ===============================

17/17 Test #15: aligator-test-py-mpc .....................   Passed    5.37 sec

94% tests passed, 1 tests failed out of 17

Total Test time (real) =  14.32 sec

The following tests FAILED:
	 16 - aligator-test-py-rollout (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
