From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Mon, 05 Jan 2026 22:41:49 +0000
Message-ID: <477297.c3712336504@nixpkgs.nixlore.dev>
In-Reply-To: <477297@nixpkgs.nixlore.dev>
References: <477297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477297#issuecomment-3712336504
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477297`
Commit: `de01d2a4c7416405f2ab44caf4f7935b2fb53f54`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.spyder
- python313Packages.spyder.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- spyder
- spyder.dist

  :x: 7 packages failed to build:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- python314Packages.atopile
- python314Packages.atopile.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 8 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python314Packages.python-lsp-ruff
- python314Packages.python-lsp-ruff.dist
- textlsp
- textlsp.dist

---

Error logs: `x86_64-linux`

atopile
<pre>  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/core/solver/test_literal_folding.py::test_can_evaluate_literals - ExceptionGroup: Hypothesis found 2 distinct failures. (2 sub-exceptions)
ERROR test/test_lsp_completion.py
= 1 failed, 1309 passed, 26 skipped, 21 xfailed, 4 warnings, 1 error in 134.33s (0:02:14) =</pre>

python314Packages.atopile
<pre>  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/libs/kicad/test_fileformats.py::test_dump_load_equality[C_kicad_netlist_file-path2] - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED test/core/solver/test_literal_folding.py::test_can_evaluate_literals - hypothesis.errors.FlakyFailure: Inconsistent results from replaying a test case!
  last: INTERESTING from Failed at /nix/store/87niicfndnfqsi1wvjkzzh05fg8y7jhb-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/outcomes.py:177
    context: AttributeError at /nix/store/9193nxrfr6fcsr4jbfynrwz1k8saz28d-python3.14-pint-0.25.2/lib/python3.14/site-packages/pint/facets/plain/unit.py:92
  this: INTERESTING from FlakyStrategyDefinition at /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/internal/conjecture/datatree.py:1106 (2 sub-exceptions)
ERROR test/test_lsp_completion.py
= 2 failed, 1308 passed, 26 skipped, 21 xfailed, 4 warnings, 1 error in 69.27s (0:01:09) =</pre>

vectorcode
<pre>configfile: pyproject.toml
plugins: anyio-4.12.0, asyncio-1.3.0, hypothesis-6.145.1
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 242 items / 1 error / 17 deselected / 225 selected

==================================== ERRORS ====================================
______________________ ERROR collecting tests/test_lsp.py ______________________
ImportError while importing test module &#x27;/build/source/tests/test_lsp.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_lsp.py:8: in &lt;module&gt;
    from pygls.server import LanguageServer
E   ImportError: cannot import name &#x27;LanguageServer&#x27; from &#x27;pygls.server&#x27; (/nix/store/dk2wpvjcr38v7rwgh1y1l9vykdndbwlm-python3.13-pygls-2.0.0/lib/python3.13/site-packages/pygls/server.py)
=========================== short test summary info ============================
ERROR tests/test_lsp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 17 deselected, 1 error in 5.53s ========================</pre>
