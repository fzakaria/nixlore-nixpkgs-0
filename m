From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.buildEnv: enable strictDeps, enable structuredAttrs
Date: Tue, 01 Sep 2026 09:53:48 +0000
Message-ID: <558534.c5492182705@nixpkgs.nixlore.dev>
In-Reply-To: <558534@nixpkgs.nixlore.dev>
References: <558534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558534#issuecomment-5492182705
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558534 --package python3.tests`
Commit: `0173aad86eae43a6bfad0b34828258218c843d41`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python3.tests.condaExamplePackage
- python3.tests.nixenv
- python3.tests.plain-venv
- python3.tests.tkinter

  :white_check_mark: 7 packages built:

- python3.tests.editable-script
- python3.tests.nixenv-venv
- python3.tests.nixenv-virtualenv
- python3.tests.pkg-config
- python3.tests.plain
- python3.tests.test-packageOverrides
- python3.tests.test-pythonPackagesExtensions

---

python3.tests.nixenv
<pre>test_base_prefix (test_python.TestCasePython.test_base_prefix) ... FAIL
test_interpreter (test_python.TestCasePython.test_interpreter) ... ok
test_prefix (test_python.TestCasePython.test_prefix) ... ok
test_python_version (test_python.TestCasePython.test_python_version) ... ok
test_real_prefix (test_python.TestCasePython.test_real_prefix) ... skipped &#x27;sys.real_prefix is only set by virtualenv in case of Python 2.&#x27;
test_site_prefix (test_python.TestCasePython.test_site_prefix) ... ok

======================================================================
FAIL: test_base_prefix (test_python.TestCasePython.test_base_prefix)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/tests/test_python.py&quot;, line 47, in test_base_prefix
    self.assertNotEqual(sys.base_prefix, sysconfig.get_config_var(&#x27;prefix&#x27;))
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: &#x27;/nix/store/vix85an7g3hsyraxlr6srn65kcn3cc5r-python3-3.14.7-env&#x27; == &#x27;/nix/store/vix85an7g3hsyraxlr6srn65kcn3cc5r-python3-3.14.7-env&#x27;

----------------------------------------------------------------------
Ran 6 tests in 0.004s

FAILED (failures=1, skipped=1)</pre>

python3.tests.plain-venv
<pre>test_python_version (test_python.TestCasePython.test_python_version) ... ok
test_real_prefix (test_python.TestCasePython.test_real_prefix) ... skipped &#x27;sys.real_prefix is only set by virtualenv in case of Python 2.&#x27;
test_site_prefix (test_python.TestCasePython.test_site_prefix) ... ok

======================================================================
FAIL: test_base_prefix (test_python.TestCasePython.test_base_prefix)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/tests/test_python.py&quot;, line 49, in test_base_prefix
    self.assertEqual(sys.base_prefix, sysconfig.get_config_var(&#x27;prefix&#x27;))
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: &#x27;/nix/store/i3wgy73nm57a391yardrbssr389i8zky-python3-3.14.7&#x27; != &#x27;/nix/store/inb7vdv224l0274l8d0jq4qmpqfyvq2p-python3-3.14.7-venv&#x27;
- /nix/store/i3wgy73nm57a391yardrbssr389i8zky-python3-3.14.7
+ /nix/store/inb7vdv224l0274l8d0jq4qmpqfyvq2p-python3-3.14.7-venv

----------------------------------------------------------------------
Ran 6 tests in 0.003s

FAILED (failures=1, skipped=1)</pre>

This looks kind of bad, but `python3.tests.nixenv` and `python3.tests.plain-venv` [have been broken for a long time](https://github.com/NixOS/nixpkgs/issues/558576) and the other two are failing because [`python3Packages.sphinx` is currently broken on staging](https://github.com/NixOS/nixpkgs/pull/528957#issuecomment-5492172456)...
