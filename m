From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-ocaml-interface: 0.24.2 -> 0.26.0
Date: Mon, 20 Jul 2026 14:20:12 +0000
Message-ID: <518562.c5023299370@nixpkgs.nixlore.dev>
In-Reply-To: <518562@nixpkgs.nixlore.dev>
References: <518562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518562#issuecomment-5023299370
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing `python314Packages.tree-sitter-grammars.tree-sitter-ocaml-interface` fail to build on Darwin:
```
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
unpacking source archive /nix/store/sqsdnfi0pxc2ivhi5izwiz32hrra7fqx-python-tree-sitter-ocaml-interface-source
source root is python-tree-sitter-ocaml-interface-source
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
[1m* Getting build dependencies for wheel...[0m
/nix/store/39l0g2crpvjj5awjwgqndbmdvr00aq7i-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/config/expand.py:128: SetuptoolsWarning: File '/nix/var/nix/b/1cpmvy73yb0r299ws79v41ivwp/python-tree-sitter-ocaml-interface-source/README.md' cannot be found
  for path in _filter_existing_files(_filepaths)
running egg_info
creating tree_sitter_ocaml_interface.egg-info
writing tree_sitter_ocaml_interface.egg-info/PKG-INFO
writing dependency_links to tree_sitter_ocaml_interface.egg-info/dependency_links.txt
writing requirements to tree_sitter_ocaml_interface.egg-info/requires.txt
writing top-level names to tree_sitter_ocaml_interface.egg-info/top_level.txt
writing manifest file 'tree_sitter_ocaml_interface.egg-info/SOURCES.txt'
reading manifest file 'tree_sitter_ocaml_interface.egg-info/SOURCES.txt'
writing manifest file 'tree_sitter_ocaml_interface.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
/nix/store/39l0g2crpvjj5awjwgqndbmdvr00aq7i-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/config/expand.py:128: SetuptoolsWarning: File '/nix/var/nix/b/1cpmvy73yb0r299ws79v41ivwp/python-tree-sitter-ocaml-interface-source/README.md' cannot be found
  for path in _filter_existing_files(_filepaths)
running bdist_wheel
running build
running build_py
creating build/lib.macosx-14.0-arm64-cpython-314/tree_sitter_ocaml_interface
copying tree_sitter_ocaml_interface/__init__.py -> build/lib.macosx-14.0-arm64-cpython-314/tree_sitter_ocaml_interface
running egg_info
writing tree_sitter_ocaml_interface.egg-info/PKG-INFO
writing dependency_links to tree_sitter_ocaml_interface.egg-info/dependency_links.txt
writing requirements to tree_sitter_ocaml_interface.egg-info/requires.txt
writing top-level names to tree_sitter_ocaml_interface.egg-info/top_level.txt
reading manifest file 'tree_sitter_ocaml_interface.egg-info/SOURCES.txt'
writing manifest file 'tree_sitter_ocaml_interface.egg-info/SOURCES.txt'
copying tree_sitter_ocaml_interface/binding.c -> build/lib.macosx-14.0-arm64-cpython-314/tree_sitter_ocaml_interface
running build_ext
building '_binding' extension
creating build/temp.macosx-14.0-arm64-cpython-314/tree_sitter_ocaml_interface
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -I/nix/store/llk2h8rxqzv7zh53bi413ffibjrxskxw-python3-3.14.6/include/python3.14 -c tree_sitter_ocaml_interface/binding.c -o build/temp.macosx-14.0-arm64-cpython-314/tree_sitter_ocaml_interface/binding.o -std=c11
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/vl1ia7h282v83hypm6w4nrl53pig795a-tzdata-2026b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/vl1ia7h282v83hypm6w4nrl53pig795a-tzdata-2026b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.macosx-14.0-arm64-cpython-314/tree_sitter_ocaml_interface/binding.o /nix/store/w843nrdlbl0rwa2ap9r89zimv5zks4d0-tree-sitter-ocaml_interface-0.25.0/parser -L/nix/store/llk2h8rxqzv7zh53bi413ffibjrxskxw-python3-3.14.6/lib -o build/lib.macosx-14.0-arm64-cpython-314/tree_sitter_ocaml_interface/_binding.cpython-314-darwin.so
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.3/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib'
ld: warning: directory not found for option '-L/nix/store/vl1ia7h282v83hypm6w4nrl53pig795a-tzdata-2026b/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.3/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib'
ld: warning: directory not found for option '-L/nix/store/vl1ia7h282v83hypm6w4nrl53pig795a-tzdata-2026b/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib'
installing to build/bdist.macosx-14.0-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-14.0-arm64/wheel
creating build/bdist.macosx-14.0-arm64/wheel/tree_sitter_ocaml_interface
copying build/lib.macosx-14.0-arm64-cpython-314/tree_sitter_ocaml_interface/_binding.cpython-314-darwin.so -> build/bdist.macosx-14.0-arm64/wheel/./tree_sitter_ocaml_interface
copying build/lib.macosx-14.0-arm64-cpython-314/tree_sitter_ocaml_interface/binding.c -> build/bdist.macosx-14.0-arm64/wheel/./tree_sitter_ocaml_interface
copying build/lib.macosx-14.0-arm64-cpython-314/tree_sitter_ocaml_interface/__init__.py -> build/bdist.macosx-14.0-arm64/wheel/./tree_sitter_ocaml_interface
running install_egg_info
Copying tree_sitter_ocaml_interface.egg-info to build/bdist.macosx-14.0-arm64/wheel/./tree_sitter_ocaml_interface-0.25.0-py3.14.egg-info
running install_scripts
creating build/bdist.macosx-14.0-arm64/wheel/tree_sitter_ocaml_interface-0.25.0.dist-info/WHEEL
creating '/nix/var/nix/b/1cpmvy73yb0r299ws79v41ivwp/python-tree-sitter-ocaml-interface-source/dist/.tmp-q3th57di/tree_sitter_ocaml_interface-0.25.0-cp314-cp314-macosx_14_0_arm64.whl' and adding 'build/bdist.macosx-14.0-arm64/wheel' to it
adding 'tree_sitter_ocaml_interface/__init__.py'
adding 'tree_sitter_ocaml_interface/_binding.cpython-314-darwin.so'
adding 'tree_sitter_ocaml_interface/binding.c'
adding 'tree_sitter_ocaml_interface-0.25.0.dist-info/METADATA'
adding 'tree_sitter_ocaml_interface-0.25.0.dist-info/WHEEL'
adding 'tree_sitter_ocaml_interface-0.25.0.dist-info/top_level.txt'
adding 'tree_sitter_ocaml_interface-0.25.0.dist-info/RECORD'
removing build/bdist.macosx-14.0-arm64/wheel
[1m[92mSuccessfully built [4mtree_sitter_ocaml_interface-0.25.0-cp314-cp314-macosx_14_0_arm64.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tree_sitter_ocaml_interface-0.25.0-cp314-cp314-macosx_14_0_arm64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed tree_sitter_ocaml_interface-0.25.0-cp314-cp314-macosx_14_0_arm64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/var/nix/b/1cpmvy73yb0r299ws79v41ivwp/ in /nix/store/6pz725xggq9py37llhmhydc2p9m72jy0-python3.14-python-tree-sitter-ocaml-interface-0.25.0...
patching script interpreter paths in /nix/store/6pz725xggq9py37llhmhydc2p9m72jy0-python3.14-python-tree-sitter-ocaml-interface-0.25.0
stripping (with command strip and flags -S) in  /nix/store/6pz725xggq9py37llhmhydc2p9m72jy0-python3.14-python-tree-sitter-ocaml-interface-0.25.0/lib
checking for references to /nix/var/nix/b/1cpmvy73yb0r299ws79v41ivwp/ in /nix/store/r3x9pcqipgk167lbfyggr8vz4v4scca0-python3.14-python-tree-sitter-ocaml-interface-0.25.0-dist...
patching script interpreter paths in /nix/store/r3x9pcqipgk167lbfyggr8vz4v4scca0-python3.14-python-tree-sitter-ocaml-interface-0.25.0-dist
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
Check whether the following modules can be imported: tree_sitter_ocaml_interface
Traceback (most recent call last):
  File [35m"<string>"[0m, line [35m1[0m, in [35m<module>[0m
    import sys; import importlib; [31mlist[0m[1;31m(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))[0m
                                  [31m~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"<string>"[0m, line [35m1[0m, in [35m<lambda>[0m
    import sys; import importlib; list(map(lambda mod: [31mimportlib.import_module[0m[1;31m(mod)[0m, sys.argv[1:]))
                                                       [31m~~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^[0m
  File [35m"/nix/store/llk2h8rxqzv7zh53bi413ffibjrxskxw-python3-3.14.6/lib/python3.14/importlib/__init__.py"[0m, line [35m88[0m, in [35mimport_module[0m
    return [31m_bootstrap._gcd_import[0m[1;31m(name[level:], package, level)[0m
           [31m~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"<frozen importlib._bootstrap>"[0m, line [35m1406[0m, in [35m_gcd_import[0m
  File [35m"<frozen importlib._bootstrap>"[0m, line [35m1371[0m, in [35m_find_and_load[0m
  File [35m"<frozen importlib._bootstrap>"[0m, line [35m1342[0m, in [35m_find_and_load_unlocked[0m
  File [35m"<frozen importlib._bootstrap>"[0m, line [35m938[0m, in [35m_load_unlocked[0m
  File [35m"<frozen importlib._bootstrap_external>"[0m, line [35m759[0m, in [35mexec_module[0m
  File [35m"<frozen importlib._bootstrap>"[0m, line [35m491[0m, in [35m_call_with_frames_removed[0m
  File [35m"/nix/store/6pz725xggq9py37llhmhydc2p9m72jy0-python3.14-python-tree-sitter-ocaml-interface-0.25.0/lib/python3.14/site-packages/tree_sitter_ocaml_interface/__init__.py"[0m, line [35m30[0m, in [35m<module>[0m
    from ._binding import language
[1;35mImportError[0m: [35mdlopen(/nix/store/6pz725xggq9py37llhmhydc2p9m72jy0-python3.14-python-tree-sitter-ocaml-interface-0.25.0/lib/python3.14/site-packages/tree_sitter_ocaml_interface/_binding.cpython-314-darwin.so, 0x0002): symbol not found in flat namespace '_tree_sitter_ocaml_interface'[0m
```
