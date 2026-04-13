From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uncalled-for: init at 0.3.1
Date: Mon, 13 Apr 2026 11:23:37 +0000
Message-ID: <509506.c4235997528@nixpkgs.nixlore.dev>
In-Reply-To: <509506@nixpkgs.nixlore.dev>
References: <509506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509506#issuecomment-4235997528
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509506`
Commit: `0ebeecb87ef75545e8395b7de9634fa3848fa8f7`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.uncalled-for
- python313Packages.uncalled-for.dist
- python314Packages.uncalled-for
- python314Packages.uncalled-for.dist

---

Error logs: `x86_64-linux`

python313Packages.uncalled-for
<pre>Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: uncalled_for
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --cov=src/uncalled_for --cov=tests --cov-report=term-missing:skip-covered --cov-branch --cov-fail-under=100 --timeout=30
  inifile: /build/source/pyproject.toml
  rootdir: /build/source
</pre>

python314Packages.uncalled-for
<pre>Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: uncalled_for
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
ERROR: usage: python3.14 -m pytest [options] [file_or_dir] [file_or_dir] [...]
python3.14 -m pytest: error: unrecognized arguments: --cov=src/uncalled_for --cov=tests --cov-report=term-missing:skip-covered --cov-branch --cov-fail-under=100 --timeout=30
  inifile: /build/source/pyproject.toml
  rootdir: /build/source
</pre>
```text
       > Executing pytestCheckPhase
       > pytest flags: -m pytest
       > ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
       > __main__.py: error: unrecognized arguments: --cov=src/uncalled_for --cov=tests --cov-report=term-missing:skip-covered --cov-branch --cov-fail-under=100 --timeout=30
       >   inifile: /build/source/pyproject.toml
[...]
       > stripping (with command strip and flags -S -p) in  /nix/store/lsws0jd38sh3c39ykq834aw8716yq7ak-python3.14-uncalled-for-0.3.1/lib
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: uncalled_for
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > pytest flags: -m pytest
       > ERROR: usage: python3.14 -m pytest [options] [file_or_dir] [file_or_dir] [...]
       > python3.14 -m pytest: error: unrecognized arguments: --cov=src/uncalled_for --cov=tests --cov-report=term-missing:skip-covered --cov-branch --cov-fail-under=100 --timeout=30
```
Adding `pytest-cov-stub` could help.
