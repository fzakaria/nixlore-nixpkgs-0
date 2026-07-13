From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sideband: 1.9.7 -> 2.0.0
Date: Mon, 13 Jul 2026 05:54:35 +0000
Message-ID: <541195.c4954855905@nixpkgs.nixlore.dev>
In-Reply-To: <541195@nixpkgs.nixlore.dev>
References: <541195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541195#issuecomment-4954855905
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol 

Seems to be a test bug in `python3.14-pyobjus-1.2.4`.

Might need to patch the Makefile to disable `doCheck` on `aarch64-darwin`.

```
nix log /nix/store/pj8cilkbf3k88fwal3in0z3ym53x70a5-python3.14-pyobjus-1.2.4.drv
warning: unknown setting 'eval-cores'
warning: unknown setting 'lazy-trees'
structuredAttrs is enabled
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
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qjpvsymsy9r1df0nsvrjif4lihlh8xir-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tools/buildprotocols.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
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
* Getting build dependencies for wheel...
Pyobjus platform is darwin
/nix/store/39l0g2crpvjj5awjwgqndbmdvr00aq7i-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating pyobjus.egg-info
writing pyobjus.egg-info/PKG-INFO
writing dependency_links to pyobjus.egg-info/dependency_links.txt
writing top-level names to pyobjus.egg-info/top_level.txt
writing manifest file 'pyobjus.egg-info/SOURCES.txt'
reading manifest file 'pyobjus.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'pyobjus.egg-info/SOURCES.txt'
* Building wheel...
Pyobjus platform is darwin
/nix/store/39l0g2crpvjj5awjwgqndbmdvr00aq7i-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib.macosx-14.0-arm64-cpython-314/pyobjus
copying pyobjus/dylib_manager.py -> build/lib.macosx-14.0-arm64-cpython-314/pyobjus
copying pyobjus/protocols.py -> build/lib.macosx-14.0-arm64-cpython-314/pyobjus
copying pyobjus/__init__.py -> build/lib.macosx-14.0-arm64-cpython-314/pyobjus
copying pyobjus/objc_py_types.py -> build/lib.macosx-14.0-arm64-cpython-314/pyobjus
creating build/lib.macosx-14.0-arm64-cpython-314/pyobjus/consts
copying pyobjus/consts/__init__.py -> build/lib.macosx-14.0-arm64-cpython-314/pyobjus/consts
copying pyobjus/consts/corebluetooth.py -> build/lib.macosx-14.0-arm64-cpython-314/pyobjus/consts
running build_ext
[1/1] Cythonizing pyobjus/pyobjus.pyx
warning: pyobjus/pyobjus_conversions.pxi:118:8: The 'IF' statement is deprecated and will be removed in a future Cython version. Consider using runtime conditions or C macros instead. See https://g>
warning: pyobjus/pyobjus.pyx:444:12: The 'IF' statement is deprecated and will be removed in a future Cython version. Consider using runtime conditions or C macros instead. See https://github.com/c>
warning: pyobjus/pyobjus.pyx:477:16: The 'IF' statement is deprecated and will be removed in a future Cython version. Consider using runtime conditions or C macros instead. See https://github.com/c>
building 'pyobjus' extension
creating build/temp.macosx-14.0-arm64-cpython-314/pyobjus
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -I/nix/store/llk2h8rxqzv7zh53bi413ffibjrxskxw-python3-3.14.6/include/python3.14 -c pyobjus/pyobjus.c -o build/temp>
In file included from pyobjus/pyobjus.c:1158:
pyobjus/_runtime.h:31:1: warning: pointer is missing a nullability type specifier (_Nonnull, _Nullable, or _Null_unspecified) [-Wnullability-completeness]
   31 | id allocAndInitAutoreleasePool() {
      | ^
pyobjus/_runtime.h:31:1: note: insert '_Nullable' if the pointer may be null
   31 | id allocAndInitAutoreleasePool() {
      | ^
      |    _Nullable
pyobjus/_runtime.h:31:1: note: insert '_Nonnull' if the pointer should never be null
```
