From: "aodinaev" <aodinaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apache-airflow: task-sdk's copied config_templates bytecode collides with airflow-core in python3.withPackages
Date: Thu, 12 Nov 2026 17:15:20 +0000
Message-ID: <587274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587274
X-GitHub-Login: aodinaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`apache-airflow`'s `python-package.nix` builds `task-sdk` by copying all of airflow-core's `config_templates/` into it:
```nix
# task-sdk needs config.yml from core subpackage
mkdir -p src/airflow/config_templates
cp ../airflow-core/src/airflow/config_templates/* src/airflow/config_templates/
```
Both packages then install `airflow/config_templates/`. The sources are byte-identical, which `buildEnv` accepts (`checkCollisionContents`). Their `__pycache__/*.pyc` are not: each embeds its own store path. As a result, any `python3.withPackages` env containing Airflow fails to build.

The standalone `pkgs.apache-airflow` app is unaffected because it never goes through `buildEnv`. The failure appears when Airflow is used as a library, e.g. a project env whose DAG code imports `airflow.sdk`.

### Steps to reproduce
```nix
# repro.nix — nix-build repro.nix
let
  pkgs = import <nixpkgs> { };
  ps = pkgs.python3.pkgs;
  airflow = ps.callPackage "${pkgs.path}/pkgs/by-name/ap/apache-airflow/python-package.nix" {
    enabledProviders = [ ];
  };
in
pkgs.python3.withPackages (_: [ airflow ])
```
```
pkgs.buildEnv error: two given paths contain a conflicting subpath:
  `/nix/store/…-python3.14-apache-airflow-task-sdk-3.3.1/lib/python3.14/site-packages/airflow/config_templates/__pycache__/airflow_local_settings.cpython-314.pyc' and
  `/nix/store/…-python3.14-apache-airflow-core-3.3.1/lib/python3.14/site-packages/airflow/config_templates/__pycache__/airflow_local_settings.cpython-314.pyc'
```
`pkgs.apache-airflow.pythonPackages.apache-airflow` is the same derivation and fails the same way.

### Expected behaviour

Airflow can be added to a `python3.withPackages` env without collisions.

### Analysis

task-sdk reads only three files from that directory. All are data files, located relative to its own module (`airflow/sdk/configuration.py`, `_default_config_file_path`):

- `config.yml`
- `provider_config_fallback_defaults.cfg`
- `unit_tests.cfg` (via `load_test_config()` when `core.unit_test_mode` is on)

Upstream marks this as temporary ("TODO: Task SDK will have its own config.yml"). The only `.py` reference is the dotted path `airflow.config_templates.airflow_local_settings.DEFAULT_LOGGING_CONFIG` in `airflow/sdk/_shared/logging/factory.py`. It is imported by module name, so it resolves to core's copy, and core is always present via the `apache-airflow` metapackage.

### Proposed fix

In `taskSdk`'s `postPatch`, copy only the data files task-sdk reads. No Python modules are then duplicated, so no bytecode collides. The three files are byte-identical to core's, which `buildEnv` accepts. hatchling ships them without an `__init__.py`, and `airflow.config_templates` stays owned by core.
```diff
-        # task-sdk needs config.yml from core subpackage
+        # task-sdk reads these data files from core relative to its own module
         mkdir -p src/airflow/config_templates
-        cp ../airflow-core/src/airflow/config_templates/* src/airflow/config_templates/
+        cp ../airflow-core/src/airflow/config_templates/{config.yml,provider_config_fallback_defaults.cfg,unit_tests.cfg} src/airflow/config_templates/
```
Tested at the pin below:

- task-sdk, airflow-core and the metapackage build.
- The metapackage's `installCheckPhase` passes (`airflow version`, `airflow db reset`).
- A plain `python3.withPackages` env with Airflow builds with no collision.
- In that env, and with each package in its own store path:
  - the SDK's `conf` works;
  - the default logging config (`airflow.config_templates.airflow_local_settings`, resolved from core) works;
  - `load_test_config()` works.

Caveat: task-sdk used *without* airflow-core would no longer provide `airflow.config_templates.airflow_local_settings`. Within nixpkgs, task-sdk is only consumed via airflow-core and the metapackage.

To keep the file list in sync across version bumps, the PR could also give task-sdk an install check that runs `from airflow.sdk.configuration import conf; conf.load_test_config()` with only task-sdk and its dependencies on the path. In a merged env, core's copy would mask a missing file.

Downstream we currently apply this change as an override of task-sdk's `postPatch`, rewiring airflow-core and the metapackage onto the patched task-sdk. Happy to open a PR with the fix above.

### Metadata

- nixpkgs: `nixpkgs-unstable` @ `b1b875982b17dabde9b4a37f3e229e74913e6db3`
- apache-airflow 3.3.1, Python 3.14.7, x86_64-linux
- File: `pkgs/by-name/ap/apache-airflow/python-package.nix`

### Notify maintainers

@taranarmo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/587274
