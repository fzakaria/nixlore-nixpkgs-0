From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyvesync: 2.1.18 -> 3.0.0
Date: Thu, 25 Sep 2025 18:11:49 +0000
Message-ID: <446096.c3335314092@nixpkgs.nixlore.dev>
In-Reply-To: <446096@nixpkgs.nixlore.dev>
References: <446096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446096#issuecomment-3335314092
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446096`
Commit: `cd2f84efa86e646ffb496b275554dda0152cc0dd`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.vesync

  :white_check_mark: 4 packages built:

- python312Packages.pyvesync
- python312Packages.pyvesync.dist
- python313Packages.pyvesync
- python313Packages.pyvesync.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.vesync
<pre>Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest tests/components/vesync --ignore-glob=tests/hassfest --ignore-glob=tests/pylint --ignore-glob=tests/test_circular_imports.py --ignore-glob=tests/components --deselect=tests/test_config.py::test_merge --deselect=tests/util/test_package.py::test_check_package_fragment --deselect=tests/test_bootstrap.py::test_setup_hass_takes_longer_than_log_slow_startup --deselect=tests/test_test_fixtures.py::test_evict_faked_translations --deselect=tests/helpers/test_backup.py::test_async_get_manager --deselect=tests/scripts/test_check_config.py::test_config_platform_valid --deselect=tests/test_data_entry_flow.py::test_section_in_serializer --deselect=tests/test_config_entries.py::test_async_update_entry_unique_id_collision --dist=loadfile --showlocals
ImportError while loading conftest '/build/source/tests/components/vesync/conftest.py'.
tests/components/vesync/conftest.py:9: in <module>
    from pyvesync.vesyncbulb import VeSyncBulb
E   ModuleNotFoundError: No module named 'pyvesync.vesyncbulb'</pre>
