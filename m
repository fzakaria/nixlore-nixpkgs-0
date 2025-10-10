From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python313Packages.aioamazondevices: 6.2.8 -> 6.4.0
Date: Fri, 10 Oct 2025 07:17:03 +0000
Message-ID: <450580.c3388602526@nixpkgs.nixlore.dev>
In-Reply-To: <450580@nixpkgs.nixlore.dev>
References: <450580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450580#issuecomment-3388602526
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450580`
Commit: `f12184ddadabbb47d27ba4c3a2c92af76b3f7bb1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.alexa_devices

  :white_check_mark: 4 packages built:

- python312Packages.aioamazondevices
- python312Packages.aioamazondevices.dist
- python313Packages.aioamazondevices
- python313Packages.aioamazondevices.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.alexa_devices
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest tests/components/alexa_devices --ignore-glob=tests/hassfest --ignore-glob=tests/pylint --ignore-glob=tests/test_circular_imports.py --ignore-glob=tests/components --deselect=tests/test_config.py::test_merge --deselect=tests/util/test_package.py::test_check_package_fragment --deselect=tests/test_bootstrap.py::test_setup_hass_takes_longer_than_log_slow_startup --deselect=tests/test_test_fixtures.py::test_evict_faked_translations --deselect=tests/helpers/test_backup.py::test_async_get_manager --deselect=tests/scripts/test_check_config.py::test_config_platform_valid --deselect=tests/test_data_entry_flow.py::test_section_in_serializer --deselect=tests/test_config_entries.py::test_async_update_entry_unique_id_collision --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/alexa_devices/conftest.py&#x27;.
tests/components/alexa_devices/conftest.py:17: in &lt;module&gt;
    from .const import TEST_DEVICE_1, TEST_DEVICE_1_SN, TEST_PASSWORD, TEST_USERNAME
tests/components/alexa_devices/const.py:25: in &lt;module&gt;
    &quot;dnd&quot;: AmazonDeviceSensor(name=&quot;dnd&quot;, value=False, error=False, scale=None),
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   TypeError: AmazonDeviceSensor.__init__() missing 2 required positional arguments: &#x27;error_type&#x27; and &#x27;error_msg&#x27;</pre>
