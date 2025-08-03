From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.findpython: 0.6.3 -> 0.7.0
Date: Sun, 03 Aug 2025 21:10:27 +0000
Message-ID: <430749.c3148700127@nixpkgs.nixlore.dev>
In-Reply-To: <430749@nixpkgs.nixlore.dev>
References: <430749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430749#issuecomment-3148700127
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430749`
Commit: `5bd95ba6625805d711312730f7b789d6e26063cb`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- pdm
- pdm.dist
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-export.dist
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-shell.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist

  :white_check_mark: 4 packages built:

- python312Packages.findpython
- python312Packages.findpython.dist
- python313Packages.findpython
- python313Packages.findpython.dist

---

Error logs: `x86_64-linux`

pdm
<pre>tests/cli/test_python.py:193: RuntimeError
---------------------------- Captured stdout setup -----------------------------
Changes are written to pyproject.toml.
------------------------------ Captured log call -------------------------------
DEBUG    pdm.termui:python.py:153 Installing cpython@3.10.8 to /build/pytest-of-nixbld/pytest-0/popen-gw23/test_find_python0/pythons/cpython@3.10.8
=============================== warnings summary ===============================
tests/test_integration.py:28: 24 warnings
  /build/source/tests/test_integration.py:28: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(reruns=3)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/test_integration.py:112: Need at least 2 Python versions to test
SKIPPED [1] tests/test_utils.py:170: Windows test
SKIPPED [1] tests/test_integration.py:47: Need at least 2 Python versions to test
SKIPPED [1] tests/test_integration.py:58: Need at least 2 Python versions to test
SKIPPED [1] tests/test_integration.py:99: Need at least 2 Python versions to test
FAILED tests/cli/test_python.py::test_find_python - RuntimeError: Call command ['py', 'find', '3.10.8'] failed(1): [PermissionError]: [Errno 13] Permission denied: '/build/pytest-of-nixbld/pytest-0/popen-gw23/test_find_python0/pythons/cpython@3.10.8/bin/python3'
WARNING: Add '-v' to see the detailed traceback
============ 1 failed, 962 passed, 5 skipped, 24 warnings in 10.37s ============</pre>

poetry
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built poetry-2.1.3-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/poetry-2.1.3...OK
Repacking wheel as ./poetry-2.1.3-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for poetry-2.1.3-py3-none-any.whl
  - findpython<0.7.0,>=0.6.2 not satisfied by version 0.7.0</pre>
