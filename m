From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.psycopg
Date: Sat, 21 Mar 2026 19:25:19 +0000
Message-ID: <502015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502015
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

```
{
  description = "paperless-ngx build test";
  inputs.nixpkgs.url = "nixpkgs/nixos-25.11";
  outputs = { self, nixpkgs }: {
    packages.x86_64-linux.default =
      let pkgs = import nixpkgs { system = "x86_64-linux"; };
      in pkgs.paperless-ngx;
  };
}
```
`nix build .#`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing sphinx-hook
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8zl842dwxygfmkrnrclipkndjs4jchn8-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tools/update_oids.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/90l1j7ln0y2jz2mlw2xj2kfx0qfzknwy-ctypes.patch
patching file psycopg/psycopg/pq/_pq_ctypes.py
patching file tests/fix_pq.py
Hunk #1 succeeded at 49 (offset -1 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
running egg_info
creating psycopg.egg-info
writing psycopg.egg-info/PKG-INFO
writing dependency_links to psycopg.egg-info/dependency_links.txt
writing requirements to psycopg.egg-info/requires.txt
writing top-level names to psycopg.egg-info/top_level.txt
writing manifest file 'psycopg.egg-info/SOURCES.txt'
reading manifest file 'psycopg.egg-info/SOURCES.txt'
adding license file 'LICENSE.txt'
writing manifest file 'psycopg.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
running bdist_wheel
running build
running build_py
creating build/lib/psycopg
copying psycopg/_column.py -> build/lib/psycopg
copying psycopg/generators.py -> build/lib/psycopg
copying psycopg/_server_cursor.py -> build/lib/psycopg
copying psycopg/copy.py -> build/lib/psycopg
copying psycopg/_enums.py -> build/lib/psycopg
copying psycopg/_typemod.py -> build/lib/psycopg
copying psycopg/cursor_async.py -> build/lib/psycopg
copying psycopg/_pipeline_async.py -> build/lib/psycopg
copying psycopg/_connection_info.py -> build/lib/psycopg
copying psycopg/connection.py -> build/lib/psycopg
copying psycopg/_cmodule.py -> build/lib/psycopg
copying psycopg/_compat.py -> build/lib/psycopg
copying psycopg/cursor.py -> build/lib/psycopg
copying psycopg/_server_cursor_base.py -> build/lib/psycopg
copying psycopg/postgres.py -> build/lib/psycopg
copying psycopg/_transformer.py -> build/lib/psycopg
copying psycopg/dbapi20.py -> build/lib/psycopg
copying psycopg/_dns.py -> build/lib/psycopg
copying psycopg/version.py -> build/lib/psycopg
copying psycopg/_encodings.py -> build/lib/psycopg
copying psycopg/sql.py -> build/lib/psycopg
copying psycopg/_py_transformer.py -> build/lib/psycopg
copying psycopg/conninfo.py -> build/lib/psycopg
copying psycopg/_acompat.py -> build/lib/psycopg
copying psycopg/_conninfo_utils.py -> build/lib/psycopg
copying psycopg/transaction.py -> build/lib/psycopg
copying psycopg/rows.py -> build/lib/psycopg
copying psycopg/_preparing.py -> build/lib/psycopg
copying psycopg/_queries.py -> build/lib/psycopg
copying psycopg/_server_cursor_async.py -> build/lib/psycopg
copying psycopg/_tz.py -> build/lib/psycopg
copying psycopg/adapt.py -> build/lib/psycopg
copying psycopg/_tpc.py -> build/lib/psycopg
copying psycopg/_pipeline_base.py -> build/lib/psycopg
copying psycopg/_conninfo_attempts.py -> build/lib/psycopg
copying psycopg/_typeinfo.py -> build/lib/psycopg
copying psycopg/_pipeline.py -> build/lib/psycopg
copying psycopg/_struct.py -> build/lib/psycopg
copying psycopg/_copy_base.py -> build/lib/psycopg
copying psycopg/_adapters_map.py -> build/lib/psycopg
copying psycopg/_conninfo_attempts_async.py -> build/lib/psycopg
copying psycopg/raw_cursor.py -> build/lib/psycopg
copying psycopg/__init__.py -> build/lib/psycopg
copying psycopg/abc.py -> build/lib/psycopg
copying psycopg/client_cursor.py -> build/lib/psycopg
copying psycopg/waiting.py -> build/lib/psycopg
copying psycopg/_oids.py -> build/lib/psycopg
copying psycopg/_copy_async.py -> build/lib/psycopg
copying psycopg/_copy.py -> build/lib/psycopg
copying psycopg/_wrappers.py -> build/lib/psycopg
copying psycopg/errors.py -> build/lib/psycopg
copying psycopg/_capabilities.py -> build/lib/psycopg
copying psycopg/_connection_base.py -> build/lib/psycopg
copying psycopg/_cursor_base.py -> build/lib/psycopg
copying psycopg/connection_async.py -> build/lib/psycopg
creating build/lib/psycopg/types
copying psycopg/types/none.py -> build/lib/psycopg/types
copying psycopg/types/hstore.py -> build/lib/psycopg/types
copying psycopg/types/enum.py -> build/lib/psycopg/types
copying psycopg/types/net.py -> build/lib/psycopg/types
copying psycopg/types/array.py -> build/lib/psycopg/types
copying psycopg/types/bool.py -> build/lib/psycopg/types
copying psycopg/types/numpy.py -> build/lib/psycopg/types
copying psycopg/types/range.py -> build/lib/psycopg/types
copying psycopg/types/multirange.py -> build/lib/psycopg/types
copying psycopg/types/numeric.py -> build/lib/psycopg/types
copying psycopg/types/string.py -> build/lib/psycopg/types
copying psycopg/types/uuid.py -> build/lib/psycopg/types
copying psycopg/types/__init__.py -> build/lib/psycopg/types
copying psycopg/types/composite.py -> build/lib/psycopg/types
copying psycopg/types/json.py -> build/lib/psycopg/types
copying psycopg/types/datetime.py -> build/lib/psycopg/types
copying psycopg/types/shapely.py -> build/lib/psycopg/types
creating build/lib/psycopg/crdb
copying psycopg/crdb/connection.py -> build/lib/psycopg/crdb
copying psycopg/crdb/__init__.py -> build/lib/psycopg/crdb
copying psycopg/crdb/_types.py -> build/lib/psycopg/crdb
creating build/lib/psycopg/pq
copying psycopg/pq/_enums.py -> build/lib/psycopg/pq
copying psycopg/pq/_pq_ctypes.py -> build/lib/psycopg/pq
copying psycopg/pq/pq_ctypes.py -> build/lib/psycopg/pq
copying psycopg/pq/_debug.py -> build/lib/psycopg/pq
copying psycopg/pq/__init__.py -> build/lib/psycopg/pq
copying psycopg/pq/abc.py -> build/lib/psycopg/pq
copying psycopg/pq/misc.py -> build/lib/psycopg/pq
copying psycopg/py.typed -> build/lib/psycopg
copying psycopg/pq/_pq_ctypes.pyi -> build/lib/psycopg/pq
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/psycopg
copying build/lib/psycopg/_column.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/generators.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_server_cursor.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/copy.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_enums.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_typemod.py -> build/bdist.linux-x86_64/wheel/./psycopg
creating build/bdist.linux-x86_64/wheel/psycopg/types
copying build/lib/psycopg/types/none.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/hstore.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/enum.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/net.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/array.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/bool.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/numpy.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/range.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/multirange.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/numeric.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/string.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/uuid.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/__init__.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/composite.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/json.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/datetime.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/types/shapely.py -> build/bdist.linux-x86_64/wheel/./psycopg/types
copying build/lib/psycopg/cursor_async.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_pipeline_async.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_connection_info.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/connection.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_cmodule.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_compat.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/cursor.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_server_cursor_base.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/postgres.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_transformer.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/dbapi20.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_dns.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/py.typed -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/version.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_encodings.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/sql.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_py_transformer.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/conninfo.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_acompat.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_conninfo_utils.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/transaction.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/rows.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_preparing.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_queries.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_server_cursor_async.py -> build/bdist.linux-x86_64/wheel/./psycopg
creating build/bdist.linux-x86_64/wheel/psycopg/crdb
copying build/lib/psycopg/crdb/connection.py -> build/bdist.linux-x86_64/wheel/./psycopg/crdb
copying build/lib/psycopg/crdb/__init__.py -> build/bdist.linux-x86_64/wheel/./psycopg/crdb
copying build/lib/psycopg/crdb/_types.py -> build/bdist.linux-x86_64/wheel/./psycopg/crdb
copying build/lib/psycopg/_tz.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/adapt.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_tpc.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_pipeline_base.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_conninfo_attempts.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_typeinfo.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_pipeline.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_struct.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_copy_base.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_adapters_map.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_conninfo_attempts_async.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/raw_cursor.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/__init__.py -> build/bdist.linux-x86_64/wheel/./psycopg
creating build/bdist.linux-x86_64/wheel/psycopg/pq
copying build/lib/psycopg/pq/_enums.py -> build/bdist.linux-x86_64/wheel/./psycopg/pq
copying build/lib/psycopg/pq/_pq_ctypes.pyi -> build/bdist.linux-x86_64/wheel/./psycopg/pq
copying build/lib/psycopg/pq/_pq_ctypes.py -> build/bdist.linux-x86_64/wheel/./psycopg/pq
copying build/lib/psycopg/pq/pq_ctypes.py -> build/bdist.linux-x86_64/wheel/./psycopg/pq
copying build/lib/psycopg/pq/_debug.py -> build/bdist.linux-x86_64/wheel/./psycopg/pq
copying build/lib/psycopg/pq/__init__.py -> build/bdist.linux-x86_64/wheel/./psycopg/pq
copying build/lib/psycopg/pq/abc.py -> build/bdist.linux-x86_64/wheel/./psycopg/pq
copying build/lib/psycopg/pq/misc.py -> build/bdist.linux-x86_64/wheel/./psycopg/pq
copying build/lib/psycopg/abc.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/client_cursor.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/waiting.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_oids.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_copy_async.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_copy.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_wrappers.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/errors.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_capabilities.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_connection_base.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/_cursor_base.py -> build/bdist.linux-x86_64/wheel/./psycopg
copying build/lib/psycopg/connection_async.py -> build/bdist.linux-x86_64/wheel/./psycopg
running install_egg_info
running egg_info
writing psycopg.egg-info/PKG-INFO
writing dependency_links to psycopg.egg-info/dependency_links.txt
writing requirements to psycopg.egg-info/requires.txt
writing top-level names to psycopg.egg-info/top_level.txt
reading manifest file 'psycopg.egg-info/SOURCES.txt'
adding license file 'LICENSE.txt'
writing manifest file 'psycopg.egg-info/SOURCES.txt'
Copying psycopg.egg-info to build/bdist.linux-x86_64/wheel/./psycopg-3.2.12-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/psycopg-3.2.12.dist-info/WHEEL
creating '/nix/var/nix/builds/nix-2479740-1840637784/source/psycopg/dist/.tmp-8b9p0ta1/psycopg-3.2.12-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'psycopg/__init__.py'
adding 'psycopg/_acompat.py'
adding 'psycopg/_adapters_map.py'
adding 'psycopg/_capabilities.py'
adding 'psycopg/_cmodule.py'
adding 'psycopg/_column.py'
adding 'psycopg/_compat.py'
adding 'psycopg/_connection_base.py'
adding 'psycopg/_connection_info.py'
adding 'psycopg/_conninfo_attempts.py'
adding 'psycopg/_conninfo_attempts_async.py'
adding 'psycopg/_conninfo_utils.py'
adding 'psycopg/_copy.py'
adding 'psycopg/_copy_async.py'
adding 'psycopg/_copy_base.py'
adding 'psycopg/_cursor_base.py'
adding 'psycopg/_dns.py'
adding 'psycopg/_encodings.py'
adding 'psycopg/_enums.py'
adding 'psycopg/_oids.py'
adding 'psycopg/_pipeline.py'
adding 'psycopg/_pipeline_async.py'
adding 'psycopg/_pipeline_base.py'
adding 'psycopg/_preparing.py'
adding 'psycopg/_py_transformer.py'
adding 'psycopg/_queries.py'
adding 'psycopg/_server_cursor.py'
adding 'psycopg/_server_cursor_async.py'
adding 'psycopg/_server_cursor_base.py'
adding 'psycopg/_struct.py'
adding 'psycopg/_tpc.py'
adding 'psycopg/_transformer.py'
adding 'psycopg/_typeinfo.py'
adding 'psycopg/_typemod.py'
adding 'psycopg/_tz.py'
adding 'psycopg/_wrappers.py'
adding 'psycopg/abc.py'
adding 'psycopg/adapt.py'
adding 'psycopg/client_cursor.py'
adding 'psycopg/connection.py'
adding 'psycopg/connection_async.py'
adding 'psycopg/conninfo.py'
adding 'psycopg/copy.py'
adding 'psycopg/cursor.py'
adding 'psycopg/cursor_async.py'
adding 'psycopg/dbapi20.py'
adding 'psycopg/errors.py'
adding 'psycopg/generators.py'
adding 'psycopg/postgres.py'
adding 'psycopg/py.typed'
adding 'psycopg/raw_cursor.py'
adding 'psycopg/rows.py'
adding 'psycopg/sql.py'
adding 'psycopg/transaction.py'
adding 'psycopg/version.py'
adding 'psycopg/waiting.py'
adding 'psycopg/crdb/__init__.py'
adding 'psycopg/crdb/_types.py'
adding 'psycopg/crdb/connection.py'
adding 'psycopg/pq/__init__.py'
adding 'psycopg/pq/_debug.py'
adding 'psycopg/pq/_enums.py'
adding 'psycopg/pq/_pq_ctypes.py'
adding 'psycopg/pq/_pq_ctypes.pyi'
adding 'psycopg/pq/abc.py'
adding 'psycopg/pq/misc.py'
adding 'psycopg/pq/pq_ctypes.py'
adding 'psycopg/types/__init__.py'
adding 'psycopg/types/array.py'
adding 'psycopg/types/bool.py'
adding 'psycopg/types/composite.py'
adding 'psycopg/types/datetime.py'
adding 'psycopg/types/enum.py'
adding 'psycopg/types/hstore.py'
adding 'psycopg/types/json.py'
adding 'psycopg/types/multirange.py'
adding 'psycopg/types/net.py'
adding 'psycopg/types/none.py'
adding 'psycopg/types/numeric.py'
adding 'psycopg/types/numpy.py'
adding 'psycopg/types/range.py'
adding 'psycopg/types/shapely.py'
adding 'psycopg/types/string.py'
adding 'psycopg/types/uuid.py'
adding 'psycopg-3.2.12.dist-info/licenses/LICENSE.txt'
adding 'psycopg-3.2.12.dist-info/METADATA'
adding 'psycopg-3.2.12.dist-info/WHEEL'
adding 'psycopg-3.2.12.dist-info/top_level.txt'
adding 'psycopg-3.2.12.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mpsycopg-3.2.12-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for psycopg-3.2.12-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed psycopg-3.2.12-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: buildSphinxPhase
@nix { "action": "setPhase", "phase": "buildSphinxPhase" }
Executing buildSphinxPhase
Executing sphinx-build with html builder
[01mRunning Sphinx v8.2.3[39;49;00m
[01mloading translations [en]... [39;49;00mlocale_dir /nix/var/nix/builds/nix-2479740-1840637784/source/docs/locales/en/LC_MESSAGES does not exist
locale_dir /nix/var/nix/builds/nix-2479740-1840637784/source/docs/locales/en/LC_MESSAGES does not exist
done
[01mmaking output directory... [39;49;00mdone
locale_dir /nix/var/nix/builds/nix-2479740-1840637784/source/docs/locales/en/LC_MESSAGES does not exist
loading intersphinx inventory 'py' from https://docs.python.org/3/objects.inv ...
loading intersphinx inventory 'pg2' from https://www.psycopg.org/docs/objects.inv ...
loading intersphinx inventory 'numpy' from https://numpy.org/doc/stable/objects.inv ...
locale_dir /nix/var/nix/builds/nix-2479740-1840637784/source/docs/locales/en/LC_MESSAGES does not exist
[01mbuilding [mo]: [39;49;00mtargets for 0 po files that are out of date
[01mwriting output... [39;49;00m
[01mbuilding [html]: [39;49;00mtargets for 40 source files that are out of date
[01mupdating environment: [39;49;00mlocale_dir /nix/var/nix/builds/nix-2479740-1840637784/source/docs/locales/en/LC_MESSAGES does not exist
[new config] 40 added, 0 changed, 0 removed
[01mreading sources... [39;49;00m[  2%] [35mREADME[39;49;00m
[01mreading sources... [39;49;00m[  5%] [35madvanced/adapt[39;49;00m
reading postgres libpq docs from /nix/store/k4lbplyrnz86l2si5rrl61bv8dc16b8c-libpq.sgml
parsing libpq docs from /nix/var/nix/builds/nix-2479740-1840637784/source/psycopg/.sphinx/html/doctrees/libpq-17.sgml
[01mreading sources... [39;49;00m[  8%] [35madvanced/async[39;49;00m
[01mreading sources... [39;49;00m[ 10%] [35madvanced/cursors[39;49;00m
[01mreading sources... [39;49;00m[ 12%] [35madvanced/index[39;49;00m
[01mreading sources... [39;49;00m[ 15%] [35madvanced/pipeline[39;49;00m
[01mreading sources... [39;49;00m[ 18%] [35madvanced/pool[39;49;00m
[01mreading sources... [39;49;00m[ 20%] [35madvanced/prepare[39;49;00m
[01mreading sources... [39;49;00m[ 22%] [35madvanced/rows[39;49;00m
[01mreading sources... [39;49;00m[ 25%] [35madvanced/typing[39;49;00m
[01mreading sources... [39;49;00m[ 28%] [35mapi/abc[39;49;00m
[01mreading sources... [39;49;00m[ 30%] [35mapi/adapt[39;49;00m
[01mreading sources... [39;49;00m[ 32%] [35mapi/connections[39;49;00m
[01mreading sources... [39;49;00m[ 35%] [35mapi/conninfo[39;49;00m
[01mreading sources... [39;49;00m[ 38%] [35mapi/copy[39;49;00m
[01mreading sources... [39;49;00m[ 40%] [35mapi/crdb[39;49;00m
[01mreading sources... [39;49;00m[ 42%] [35mapi/cursors[39;49;00m
[01mreading sources... [39;49;00m[ 45%] [35mapi/dns[39;49;00m
[01mreading sources... [39;49;00m[ 48%] [35mapi/errors[39;49;00m
[01mreading sources... [39;49;00m[ 50%] [35mapi/index[39;49;00m
[01mreading sources... [39;49;00m[ 52%] [35mapi/module[39;49;00m
[01mreading sources... [39;49;00m[ 55%] [35mapi/objects[39;49;00m
[01mreading sources... [39;49;00m[ 57%] [35mapi/pool[39;49;00m
[01mreading sources... [39;49;00m[ 60%] [35mapi/pq[39;49;00m
[01mreading sources... [39;49;00m[ 62%] [35mapi/rows[39;49;00m
[01mreading sources... [39;49;00m[ 65%] [35mapi/sql[39;49;00m
[01mreading sources... [39;49;00m[ 68%] [35mapi/types[39;49;00m
[01mreading sources... [39;49;00m[ 70%] [35mbasic/adapt[39;49;00m
[01mreading sources... [39;49;00m[ 72%] [35mbasic/copy[39;49;00m
[01mreading sources... [39;49;00m[ 75%] [35mbasic/from_pg2[39;49;00m
[01mreading sources... [39;49;00m[ 78%] [35mbasic/index[39;49;00m
[01mreading sources... [39;49;00m[ 80%] [35mbasic/install[39;49;00m
[01mreading sources... [39;49;00m[ 82%] [35mbasic/params[39;49;00m
[01mreading sources... [39;49;00m[ 85%] [35mbasic/pgtypes[39;49;00m
[01mreading sources... [39;49;00m[ 88%] [35mbasic/transactions[39;49;00m
[01mreading sources... [39;49;00m[ 90%] [35mbasic/usage[39;49;00m
[01mreading sources... [39;49;00m[ 92%] [35mindex[39;49;00m
[01mreading sources... [39;49;00m[ 95%] [35mnews[39;49;00m
[01mreading sources... [39;49;00m[ 98%] [35mnews_pool[39;49;00m
[01mreading sources... [39;49;00m[100%] [35mrelease[39;49;00m

[91mdocstring of psycopg_c.pq.PGcancelConn.start:5: WARNING: function PQcancelBlocking not found in libpq 17 docs [docutils][39;49;00m
[91mdocstring of psycopg_c.pq.PGcancelConn.start:5: WARNING: function PQcancelStart not found in libpq 17 docs [docutils][39;49;00m
[91m/nix/store/3qdb7nmqz5g8bhgd4dkcsr4zlgrprxd2-python3.13-psycopg-3.2.12/lib/python3.13/site-packages/psycopg/pq/_enums.py:docstring of psycopg.pq.ConnStatus.BAD:1: WARNING: function PQcancelStatus not found in libpq 17 docs [docutils][39;49;00m
[01mlooking for now-outdated files... [39;49;00mnone found
[01mpickling environment... [39;49;00mdone
[01mchecking consistency... [39;49;00mdone
[01mpreparing documents... [39;49;00mdone
[01mcopying assets... [39;49;00m
[01mcopying static files... [39;49;00m
Writing evaluated template result to /nix/var/nix/builds/nix-2479740-1840637784/source/psycopg/.sphinx/html/html/_static/basic.css
Writing evaluated template result to /nix/var/nix/builds/nix-2479740-1840637784/source/psycopg/.sphinx/html/html/_static/documentation_options.js
Writing evaluated template result to /nix/var/nix/builds/nix-2479740-1840637784/source/psycopg/.sphinx/html/html/_static/language_data.js
[01mcopying static files: [39;49;00mdone
[01mcopying extra files... [39;49;00m
[01mcopying extra files: [39;49;00mdone
[01mcopying assets: [39;49;00mdone
[01mwriting output... [39;49;00m[  2%] [32mREADME[39;49;00m
[01mwriting output... [39;49;00m[  5%] [32madvanced/adapt[39;49;00m
[01mwriting output... [39;49;00m[  8%] [32madvanced/async[39;49;00m
[01mwriting output... [39;49;00m[ 10%] [32madvanced/cursors[39;49;00m
[01mwriting output... [39;49;00m[ 12%] [32madvanced/index[39;49;00m
[01mwriting output... [39;49;00m[ 15%] [32madvanced/pipeline[39;49;00m
[01mwriting output... [39;49;00m[ 18%] [32madvanced/pool[39;49;00m
[01mwriting output... [39;49;00m[ 20%] [32madvanced/prepare[39;49;00m
[01mwriting output... [39;49;00m[ 22%] [32madvanced/rows[39;49;00m
[01mwriting output... [39;49;00m[ 25%] [32madvanced/typing[39;49;00m
[01mwriting output... [39;49;00m[ 28%] [32mapi/abc[39;49;00m
[01mwriting output... [39;49;00m[ 30%] [32mapi/adapt[39;49;00m
[01mwriting output... [39;49;00m[ 32%] [32mapi/connections[39;49;00m
[01mwriting output... [39;49;00m[ 35%] [32mapi/conninfo[39;49;00m
[01mwriting output... [39;49;00m[ 38%] [32mapi/copy[39;49;00m
[01mwriting output... [39;49;00m[ 40%] [32mapi/crdb[39;49;00m
[01mwriting output... [39;49;00m[ 42%] [32mapi/cursors[39;49;00m
[01mwriting output... [39;49;00m[ 45%] [32mapi/dns[39;49;00m
[01mwriting output... [39;49;00m[ 48%] [32mapi/errors[39;49;00m
[01mwriting output... [39;49;00m[ 50%] [32mapi/index[39;49;00m
[01mwriting output... [39;49;00m[ 52%] [32mapi/module[39;49;00m
[01mwriting output... [39;49;00m[ 55%] [32mapi/objects[39;49;00m
[01mwriting output... [39;49;00m[ 57%] [32mapi/pool[39;49;00m
[01mwriting output... [39;49;00m[ 60%] [32mapi/pq[39;49;00m
[01mwriting output... [39;49;00m[ 62%] [32mapi/rows[39;49;00m
[01mwriting output... [39;49;00m[ 65%] [32mapi/sql[39;49;00m
[01mwriting output... [39;49;00m[ 68%] [32mapi/types[39;49;00m
[01mwriting output... [39;49;00m[ 70%] [32mbasic/adapt[39;49;00m
[01mwriting output... [39;49;00m[ 72%] [32mbasic/copy[39;49;00m
[01mwriting output... [39;49;00m[ 75%] [32mbasic/from_pg2[39;49;00m
[01mwriting output... [39;49;00m[ 78%] [32mbasic/index[39;49;00m
[01mwriting output... [39;49;00m[ 80%] [32mbasic/install[39;49;00m
[01mwriting output... [39;49;00m[ 82%] [32mbasic/params[39;49;00m
[01mwriting output... [39;49;00m[ 85%] [32mbasic/pgtypes[39;49;00m
[01mwriting output... [39;49;00m[ 88%] [32mbasic/transactions[39;49;00m
[01mwriting output... [39;49;00m[ 90%] [32mbasic/usage[39;49;00m
[01mwriting output... [39;49;00m[ 92%] [32mindex[39;49;00m
[01mwriting output... [39;49;00m[ 95%] [32mnews[39;49;00m
[01mwriting output... [39;49;00m[ 98%] [32mnews_pool[39;49;00m
[01mwriting output... [39;49;00m[100%] [32mrelease[39;49;00m

[01mgenerating indices... [39;49;00mgenindex py-modindex done
[01mwriting additional pages... [39;49;00msearch done
[01mcopying images... [39;49;00m[100%] [33mpictures/adapt.svg[39;49;00m

[01mdumping search index in English (code: en)... [39;49;00mdone
[01mdumping object inventory... [39;49;00mdone
[01mbuild succeeded, 3 warnings.[39;49;00m

The HTML pages are in .sphinx/html/html.
Running phase: installSphinxPhase
@nix { "action": "setPhase", "phase": "installSphinxPhase" }
Executing installSphinxPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/3qdb7nmqz5g8bhgd4dkcsr4zlgrprxd2-python3.13-psycopg-3.2.12
checking for references to /nix/var/nix/builds/nix-2479740-1840637784/ in /nix/store/3qdb7nmqz5g8bhgd4dkcsr4zlgrprxd2-python3.13-psycopg-3.2.12...
patching script interpreter paths in /nix/store/3qdb7nmqz5g8bhgd4dkcsr4zlgrprxd2-python3.13-psycopg-3.2.12
stripping (with command strip and flags -S -p) in  /nix/store/3qdb7nmqz5g8bhgd4dkcsr4zlgrprxd2-python3.13-psycopg-3.2.12/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/8f1746mcxprphfr2xn90yv5w2ya9ck16-python3.13-psycopg-3.2.12-doc
checking for references to /nix/var/nix/builds/nix-2479740-1840637784/ in /nix/store/8f1746mcxprphfr2xn90yv5w2ya9ck16-python3.13-psycopg-3.2.12-doc...
patching script interpreter paths in /nix/store/8f1746mcxprphfr2xn90yv5w2ya9ck16-python3.13-psycopg-3.2.12-doc
shrinking RPATHs of ELF executables and libraries in /nix/store/m5fdnig6977h2jivqsd20ih14d0gv1rb-python3.13-psycopg-3.2.12-dist
checking for references to /nix/var/nix/builds/nix-2479740-1840637784/ in /nix/store/m5fdnig6977h2jivqsd20ih14d0gv1rb-python3.13-psycopg-3.2.12-dist...
patching script interpreter paths in /nix/store/m5fdnig6977h2jivqsd20ih14d0gv1rb-python3.13-psycopg-3.2.12-dist
Executing pythonRemoveTestsDir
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
Check whether the following modules can be imported: psycopg psycopg_c psycopg_pool
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
initializing postgresql
The files belonging to this database system will be owned by user "nixbld01".
This user must also own the server process.

The database cluster will be initialized with locale "C.UTF-8".
The default database encoding has accordingly been set to "UTF8".
The default text search configuration will be set to "english".

Data page checksums are disabled.

creating directory /nix/var/nix/builds/nix-2479740-1840637784/postgresql ... ok
creating subdirectories ... ok
selecting dynamic shared memory implementation ... posix
selecting default "max_connections" ... 100
selecting default "shared_buffers" ... 128MB
selecting default time zone ... UTC
creating configuration files ... ok
running bootstrap script ... ok
performing post-bootstrap initialization ... ok
syncing data to disk ... ok

initdb: warning: enabling "trust" authentication for local connections
initdb: hint: You can change this by editing pg_hba.conf or using the option -A, or --auth-local and --auth-host, the next time you run initdb.

Success. You can now start the database server using:

    pg_ctl -D /nix/var/nix/builds/nix-2479740-1840637784/postgresql -l logfile start

starting postgresql
waiting for server to start....2026-03-21 18:52:49.326 UTC [2480269] LOG:  starting PostgreSQL 17.9 on x86_64-pc-linux-gnu, compiled by clang version 21.1.7, 64-bit
2026-03-21 18:52:49.326 UTC [2480269] LOG:  listening on IPv6 address "::1", port 5432
2026-03-21 18:52:49.326 UTC [2480269] LOG:  listening on IPv4 address "127.0.0.1", port 5432
2026-03-21 18:52:49.328 UTC [2480269] LOG:  listening on Unix socket "/nix/var/nix/builds/nix-2479740-1840637784/run/postgresql/.s.PGSQL.5432"
2026-03-21 18:52:49.332 UTC [2480272] LOG:  database system was shut down at 2026-03-21 18:52:49 UTC
2026-03-21 18:52:49.336 UTC [2480269] LOG:  database system is ready to accept connections
 done
server started
setting up postgresql
CREATE ROLE
CREATE DATABASE
pytest flags: -m pytest --ignore-glob=tests/test_dns.py --ignore-glob=tests/test_dns_srv.py --ignore-glob=tests/test_typing.py --ignore-glob=tests/crdb/test_typing.py -k not\ \(test_version\)\ and\ not\ \(test_package_version\)\ and\ not\ \(test_connect_error_multi_hosts_each_message_preserved\)\ and\ not\ \(test_break_attempts\)\ and\ not\ \(test_wait_r\) -m not\ \(refcount\)\ and\ not\ \(timing\)\ and\ not\ \(flakey\) -ocache_dir=.cache
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.13.12, pytest-8.4.2, pluggy-1.6.0
cachedir: .cache
Using --randomly-seed=1508296742
default selector: EpollSelector
Server version: unknown (connection is bad: connection to server on socket "/build/run/postgresql/.s.PGSQL.5432" failed: No such file or directory
	Is the server running locally and accepting connections on that socket?)
libpq wrapper implementation: c
libpq used: 180002
libpq compiled: 180002
rootdir: /nix/var/nix/builds/nix-2479740-1840637784/source
configfile: pyproject.toml
testpaths: tests
plugins: anyio-4.11.0, pytest_randomly-3.13.0
[1mcollecting ... [0m[1m
collecting 195 items                                                           [0m[1m
collecting 571 items                                                           [0m[1m
collecting 989 items                                                           [0m[1m
collecting 2013 items                                                          [0m[1m
collecting 2518 items / 1 skipped                                              [0m[1m
collecting 3009 items / 1 skipped                                              [0m[1m
collecting 4417 items / 1 skipped                                              [0m[1m
collecting 5918 items / 1 skipped                                              [0m[1m
collected 5944 items / 587 deselected / 1 skipped / 5357 selected              [0m

tests/types/test_datetime.py 

[36m[1m=========================== short test summary info ============================[0m
[33mSKIPPED[0m [1] tests/test_gevent.py:9: could not import 'gevent': No module named 'gevent'
! _pytest.outcomes.Exit: failed to connect to the test database: connection is bad: connection to server on socket "/build/run/postgresql/.s.PGSQL.5432" failed: No such file or directory
	Is the server running locally and accepting connections on that socket? !
[33m====================== [33m[1m1 skipped[0m, [33m[1m587 deselected[0m[33m in 5.23s[0m[33m ======================[0m
stopping postgresql
waiting for server to shut down....2026-03-21 18:52:56.375 UTC [2480269] LOG:  received fast shutdown request
2026-03-21 18:52:56.377 UTC [2480269] LOG:  aborting any active transactions
2026-03-21 18:52:56.379 UTC [2480269] LOG:  background worker "logical replication launcher" (PID 2480275) exited with exit code 1
2026-03-21 18:52:56.379 UTC [2480270] LOG:  shutting down
2026-03-21 18:52:56.380 UTC [2480270] LOG:  checkpoint starting: shutdown immediate
2026-03-21 18:52:56.413 UTC [2480270] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.021 s, sync=0.009 s, total=0.034 s; sync files=308, longest=0.002 s, average=0.001 s; distance=4260 kB, estimate=4260 kB; lsn=0/1915C98, redo lsn=0/1915C98
2026-03-21 18:52:56.418 UTC [2480269] LOG:  database system is shut down
 done
server stopped
```

### Additional context

This is triggered by building `paperless-ngx` which has `psycopg` as a dependency. Replacing the target package in the minimal flake in this report with `pkgs.python313Packages.psycopg` results in no error, I don't know why.

There are build failures in Hydra, but not identical to mine. My local logs seem to indicate an inability of the `psycopg` build to connect to a postgres server, whereas the failing Hydra build seemingly does connect but still fails in the test phase.

Hydra:
`paperless-ngx`: https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.paperless-ngx.x86_64-linux
`python313Packages.psycopg`: https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.python313Packages.psycopg.x86_64-linux


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.1`
 - channels(lab): `"nixpkgs-22.11"`
 - channels(root): `"agenix, nixos-21.05-21.05.2075.ff1ea3a36c1, nixpkgs-21.05"`
 - nixpkgs: `/nix/store/mz0lssq2j8pfs3g7b1wjmcppvpyxs7nd-nixpkgs-24.11/nixpkgs`



### Notify maintainers

@leona-ya @SuperSandro2000 @erikarvstedt @mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502015
