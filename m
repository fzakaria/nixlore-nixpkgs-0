From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fava-dashboards: init at 0.0.0.dev20250929
Date: Sat, 06 Sep 2025 09:59:40 +0000
Message-ID: <432770.c3261731920@nixpkgs.nixlore.dev>
In-Reply-To: <432770@nixpkgs.nixlore.dev>
References: <432770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432770#issuecomment-3261731920
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216

The strange thing is I am unable to build the package locally with `version = "0-unstable-2025-09-06";` using this command:
```
nix-build -A python3Packages.fava-dashboards
```
With the version `0.0.0.dev20250811`, the package was building just fine.

I am getting this error:
```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this derivation will be built:
  /nix/store/c2yarq1b92y9p6w8jymc0arnh5lnv0hi-python3.13-fava-dashboards-0-unstable-2025-09-06.drv
building '/nix/store/c2yarq1b92y9p6w8jymc0arnh5lnv0hi-python3.13-fava-dashboards-0-unstable-2025-09-06.drv'...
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
unpacking source archive /nix/store/xmhvmnd0s67cdw1s1lbb31lw23nkb924-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0-unstable-2025-09-06
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Traceback (most recent call last):
  File "/nix/store/nadx96iaynbcj5kmgbmv8gc7kaq3idl5-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
    main()
    ~~~~^^
  File "/nix/store/nadx96iaynbcj5kmgbmv8gc7kaq3idl5-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nadx96iaynbcj5kmgbmv8gc7kaq3idl5-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 280, in build_wheel
    return _build_backend().build_wheel(
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        wheel_directory, config_settings, metadata_directory
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/ry5r46qw7vz3zdl2b2xd5rrjjypf7jqr-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/build.py", line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=['standard'])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ry5r46qw7vz3zdl2b2xd5rrjjypf7jqr-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/builders/plugin/interface.py", line 90, in build
    self.metadata.validate_fields()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/ry5r46qw7vz3zdl2b2xd5rrjjypf7jqr-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 265, in validate_fields
    _ = self.version
        ^^^^^^^^^^^^
  File "/nix/store/ry5r46qw7vz3zdl2b2xd5rrjjypf7jqr-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 149, in version
    self._version = self._get_version()
                    ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/ry5r46qw7vz3zdl2b2xd5rrjjypf7jqr-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 248, in _get_version
    version = self.hatch.version.cached
              ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ry5r46qw7vz3zdl2b2xd5rrjjypf7jqr-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 1456, in cached
    raise type(e)(message) from None
packaging.version.InvalidVersion: Error getting the version from source `vcs`: Invalid version: '0-unstable-2025-09-06'

ERROR Backend subprocess exited when trying to invoke build_wheel
error: builder for '/nix/store/c2yarq1b92y9p6w8jymc0arnh5lnv0hi-python3.13-fava-dashboards-0-unstable-2025-09-06.drv' failed with exit code 1;
       last 25 log lines:
       >            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
       >         wheel_directory, config_settings, metadata_directory
       >         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     )
       >     ^
       >   File "/nix/store/ry5r46qw7vz3zdl2b2xd5rrjjypf7jqr-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/build.py", line 58, in build_wheel
       >     return os.path.basename(next(builder.build(directory=wheel_directory, versions=['standard'])))
       >                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/ry5r46qw7vz3zdl2b2xd5rrjjypf7jqr-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/builders/plugin/interface.py", line 90, in build
       >     self.metadata.validate_fields()
       >     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/ry5r46qw7vz3zdl2b2xd5rrjjypf7jqr-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 265, in validate_fields
       >     _ = self.version
       >         ^^^^^^^^^^^^
       >   File "/nix/store/ry5r46qw7vz3zdl2b2xd5rrjjypf7jqr-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 149, in version
       >     self._version = self._get_version()
       >                     ~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/ry5r46qw7vz3zdl2b2xd5rrjjypf7jqr-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 248, in _get_version
       >     version = self.hatch.version.cached
       >               ^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/ry5r46qw7vz3zdl2b2xd5rrjjypf7jqr-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 1456, in cached
       >     raise type(e)(message) from None
       > packaging.version.InvalidVersion: Error getting the version from source `vcs`: Invalid version: '0-unstable-2025-09-06'
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run:
         nix log /nix/store/c2yarq1b92y9p6w8jymc0arnh5lnv0hi-python3.13-fava-dashboards-0-unstable-2025-09-06.drv
```
