From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygraphviz: unbreak on Darwin
Date: Sun, 12 Jul 2026 21:12:22 +0000
Message-ID: <541182.c4952793617@nixpkgs.nixlore.dev>
In-Reply-To: <541182@nixpkgs.nixlore.dev>
References: <541182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541182#issuecomment-4952793617
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541182`
Commit: `5cefe928eef1f37ea02cd31a03bf313853ef10a3`

---
### `aarch64-darwin`

  :x: 9 packages failed to build:

- fdroidserver
- python313Packages.amqtt
- python313Packages.visions
- python313Packages.volvooncall
- python313Packages.ydata-profiling
- python314Packages.amqtt
- python314Packages.visions
- python314Packages.volvooncall
- sbomnix

  :white_check_mark: 28 packages built:

- androguard
- apkleaks
- diffoscope
- dnsviz
- jadx
- leanblueprint (python314Packages.leanblueprint)
- napalm
- nix-visualize
- python313Packages.consonance
- python313Packages.dissononce
- python313Packages.junos-eznc
- python313Packages.leanblueprint
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.plastexdepgraph
- python313Packages.pygraphviz
- python313Packages.transitions
- python313Packages.yowsup
- python314Packages.consonance
- python314Packages.dissononce
- python314Packages.junos-eznc
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.plastexdepgraph
- python314Packages.pygraphviz
- python314Packages.transitions
- python314Packages.yowsup
- quark-engine

---

Error logs: `aarch64-darwin`

python313Packages.amqtt
<pre>    plugin = ep.load()
  File &quot;/nix/store/wi05rmjvzqahhd3xpa3vb4wjwzvb82qa-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 179, in load
    module = import_module(match.group(&#x27;module&#x27;))
  File &quot;/nix/store/wi05rmjvzqahhd3xpa3vb4wjwzvb82qa-python3-3.13.14/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1395, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1310, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1395, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;/nix/store/w6p8h3s59lyby07cki20na2qaz240w14-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/assertion/rewrite.py&quot;, line 197, in exec_module
    exec(co, module.__dict__)
    ~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/nip8vwlfczrwdkqr4j4fs27744wxj0vm-python3.13-pytest-logdog-0.1.0/lib/python3.13/site-packages/pytest_logdog/__init__.py&quot;, line 1, in &lt;module&gt;
    from pkg_resources import get_distribution, DistributionNotFound
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python313Packages.visions
<pre>tests/python_/typesets/test_python_complete_set.py: 628 warnings
tests/test_copy.py: 1 warning
tests/test_functional.py: 20 warnings
tests/test_type_convert.py: 146 warnings
  /nix/var/nix/builds/nix-66965-148207461/source/src/visions/backends/pandas/types/geometry.py:16: FutureWarning: WKTReadingError is deprecated and will be removed in a future version. Use ShapelyError instead (functions previously raising {name} will now raise a ShapelyError instead).
    from shapely.errors import WKTReadingError

tests/test_root.py::test_multiple_roots
  /nix/var/nix/builds/nix-66965-148207461/source/src/visions/typesets/typeset.py:102: UserWarning: {Generic} were isolates in the type relation map and consequently orphaned. Please add some mapping to the orphaned nodes.
    warnings.warn(message)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/pandas_/typesets/test_standard_set_sparse.py::test_contains[str_obj_sparse x String] - AssertionError: str_obj_sparse in String; expected True, got False
FAILED tests/pandas_/typesets/test_standard_set_sparse.py::test_contains[pd_string_sparse x String] - AssertionError: pd_string_sparse in String; expected True, got False
FAILED tests/pandas_/typesets/test_standard_set_sparse.py::test_inference[str_obj_sparse x Object expected False] - AssertionError: inference of str_obj_sparse expected Object to be False (ty...
FAILED tests/pandas_/typesets/test_standard_set_sparse.py::test_inference[str_obj_sparse x String expected True] - AssertionError: inference of str_obj_sparse expected String to be True (typ...
FAILED tests/pandas_/typesets/test_standard_set_sparse.py::test_inference[pd_string_sparse x Object expected False] - AssertionError: inference of pd_string_sparse expected Object to be False (...
FAILED tests/pandas_/typesets/test_standard_set_sparse.py::test_inference[pd_string_sparse x String expected True] - AssertionError: inference of pd_string_sparse expected String to be True (t...
======= 6 failed, 16521 passed, 1446 deselected, 2976 warnings in 9.11s ========</pre>

python314Packages.amqtt
<pre>    plugin = ep.load()
  File &quot;/nix/store/llk2h8rxqzv7zh53bi413ffibjrxskxw-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 179, in load
    module = import_module(match.group(&#x27;module&#x27;))
  File &quot;/nix/store/llk2h8rxqzv7zh53bi413ffibjrxskxw-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1314, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;/nix/store/z3qxbhvmy6vw4mprdwcj3ykb30c3ggsq-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/assertion/rewrite.py&quot;, line 197, in exec_module
    exec(co, module.__dict__)
    ~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/f43kap3ga2y0bd56r27wlr6x400vgiip-python3.14-pytest-logdog-0.1.0/lib/python3.14/site-packages/pytest_logdog/__init__.py&quot;, line 1, in &lt;module&gt;
    from pkg_resources import get_distribution, DistributionNotFound
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python314Packages.visions
<pre>tests/pandas_/typesets/test_complete_set.py: 283 warnings
tests/python_/typesets/test_python_complete_set.py: 283 warnings
tests/test_functional.py: 18 warnings
tests/test_type_convert.py: 71 warnings
  /nix/var/nix/builds/nix-82923-1533380734/source/src/visions/backends/pandas/types/geometry.py:16: FutureWarning: WKTReadingError is deprecated and will be removed in a future version. Use ShapelyError instead (functions previously raising {name} will now raise a ShapelyError instead).
    from shapely.errors import WKTReadingError

tests/test_root.py::test_multiple_roots
  /nix/var/nix/builds/nix-82923-1533380734/source/src/visions/typesets/typeset.py:102: UserWarning: {Generic} were isolates in the type relation map and consequently orphaned. Please add some mapping to the orphaned nodes.
    warnings.warn(message)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/pandas_/typesets/test_standard_set_sparse.py::test_contains[str_obj_sparse x String] - AssertionError: str_obj_sparse in String; expected True, got False
FAILED tests/pandas_/typesets/test_standard_set_sparse.py::test_contains[pd_string_sparse x String] - AssertionError: pd_string_sparse in String; expected True, got False
FAILED tests/pandas_/typesets/test_standard_set_sparse.py::test_inference[str_obj_sparse x String expected True] - AssertionError: inference of str_obj_sparse expected String to be True (typ...
FAILED tests/pandas_/typesets/test_standard_set_sparse.py::test_inference[str_obj_sparse x Object expected False] - AssertionError: inference of str_obj_sparse expected Object to be False (ty...
FAILED tests/pandas_/typesets/test_standard_set_sparse.py::test_inference[pd_string_sparse x String expected True] - AssertionError: inference of pd_string_sparse expected String to be True (t...
FAILED tests/pandas_/typesets/test_standard_set_sparse.py::test_inference[pd_string_sparse x Object expected False] - AssertionError: inference of pd_string_sparse expected Object to be False (...
======= 6 failed, 16521 passed, 1446 deselected, 2079 warnings in 8.97s ========</pre>
