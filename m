From: "Le0Developer" <Le0Developer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fusepy: use fuse3
Date: Thu, 25 Jun 2026 08:39:10 +0000
Message-ID: <525776.c4797378043@nixpkgs.nixlore.dev>
In-Reply-To: <525776@nixpkgs.nixlore.dev>
References: <525776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525776#issuecomment-4797378043
X-GitHub-Login: Le0Developer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This indirectly broke the `copyparty` package on darwin. It depends on fusepy for the `partyfuse` binary, but the main binary does not.
However, thanks to the added `pythonImportsCheck` directive, `libfuse` is now required at install time (instead of being a runtime error).

cc @shelvacu

Log
```
this derivation will be built:
  /nix/store/raivdvk4pyh4x406sh265a7ciyy67h0y-python3.13-fusepy-3.0.1.drv
building '/nix/store/raivdvk4pyh4x406sh265a7ciyy67h0y-python3.13-fusepy-3.0.1.drv'...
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
Running phase: unpackPhase
unpacking source archive /nix/store/2lm55sj083n3gijwy287vxqhi18gdby4-fusepy-3.0.1.tar.gz
source root is fusepy-3.0.1
setting SOURCE_DATE_EPOCH to timestamp 1537143232 of file "fusepy-3.0.1/setup.cfg"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/x9c9xlcr5ni505471kmamgq7zypg0x6q-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: ISC License (ISCL)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
writing fusepy.egg-info/PKG-INFO
writing dependency_links to fusepy.egg-info/dependency_links.txt
writing top-level names to fusepy.egg-info/top_level.txt
reading manifest file 'fusepy.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'fusepy.egg-info/SOURCES.txt'
* Building wheel...
/nix/store/x9c9xlcr5ni505471kmamgq7zypg0x6q-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: ISC License (ISCL)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib
copying fuse.py -> build/lib
installing to build/bdist.macosx-14.0-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-14.0-arm64/wheel
copying build/lib/fuse.py -> build/bdist.macosx-14.0-arm64/wheel/.
running install_egg_info
running egg_info
writing fusepy.egg-info/PKG-INFO
writing dependency_links to fusepy.egg-info/dependency_links.txt
writing top-level names to fusepy.egg-info/top_level.txt
reading manifest file 'fusepy.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'fusepy.egg-info/SOURCES.txt'
Copying fusepy.egg-info to build/bdist.macosx-14.0-arm64/wheel/./fusepy-3.0.1-py3.13.egg-info
running install_scripts
creating build/bdist.macosx-14.0-arm64/wheel/fusepy-3.0.1.dist-info/WHEEL
creating '/nix/var/nix/builds/nix-16927-52062524/fusepy-3.0.1/dist/.tmp-pyp2l4wv/fusepy-3.0.1-py3-none-any.whl' and adding 'build/bdist.macosx-14.0-arm64/wheel' to it
adding 'fuse.py'
adding 'fusepy-3.0.1.dist-info/METADATA'
adding 'fusepy-3.0.1.dist-info/WHEEL'
adding 'fusepy-3.0.1.dist-info/top_level.txt'
adding 'fusepy-3.0.1.dist-info/RECORD'
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built fusepy-3.0.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fusepy-3.0.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed fusepy-3.0.1-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-16927-52062524/ in /nix/store/3lqrinyqqmmx8crcjq984lbkyjbm4r9j-python3.13-fusepy-3.0.1...
patching script interpreter paths in /nix/store/3lqrinyqqmmx8crcjq984lbkyjbm4r9j-python3.13-fusepy-3.0.1
stripping (with command strip and flags -S) in  /nix/store/3lqrinyqqmmx8crcjq984lbkyjbm4r9j-python3.13-fusepy-3.0.1/lib
checking for references to /nix/var/nix/builds/nix-16927-52062524/ in /nix/store/gnqqy1vafk7llm0zjs2hpcyp692k9q7f-python3.13-fusepy-3.0.1-dist...
patching script interpreter paths in /nix/store/gnqqy1vafk7llm0zjs2hpcyp692k9q7f-python3.13-fusepy-3.0.1-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fuse
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1395, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/3lqrinyqqmmx8crcjq984lbkyjbm4r9j-python3.13-fusepy-3.0.1/lib/python3.13/site-packages/fuse.py", line 115, in <module>
    raise EnvironmentError('Unable to find libfuse')
OSError: Unable to find libfuse
error: Cannot build '/nix/store/raivdvk4pyh4x406sh265a7ciyy67h0y-python3.13-fusepy-3.0.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3lqrinyqqmmx8crcjq984lbkyjbm4r9j-python3.13-fusepy-3.0.1
         /nix/store/gnqqy1vafk7llm0zjs2hpcyp692k9q7f-python3.13-fusepy-3.0.1-dist
       Last 25 log lines:
       > Finished executing pythonRemoveTestsDir
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: fuse
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                   ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<string>", line 1, in <lambda>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                                        ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
       >   File "/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/importlib/__init__.py", line 88, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1395, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/nix/store/3lqrinyqqmmx8crcjq984lbkyjbm4r9j-python3.13-fusepy-3.0.1/lib/python3.13/site-packages/fuse.py", line 115, in <module>
       >     raise EnvironmentError('Unable to find libfuse')
       > OSError: Unable to find libfuse
       For full logs, run:
         nix log /nix/store/raivdvk4pyh4x406sh265a7ciyy67h0y-python3.13-fusepy-3.0.1.drv
```
