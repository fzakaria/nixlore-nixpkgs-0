From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: fix tests broken due to virtualenv update
Date: Wed, 29 Jul 2026 10:40:24 +0000
Message-ID: <546940.rc3673377269@nixpkgs.nixlore.dev>
In-Reply-To: <546940.rc3672528012@nixpkgs.nixlore.dev>
References: <546940@nixpkgs.nixlore.dev> <546940.rc3672528012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546940#discussion_r3673377269
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix
> @@ -34,6 +34,13 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  disabledTests = [
> +    # Fails due to a formatting mismatch caused by the tomlkit 0.15.0 update.
> +    # The new tomlkit version serializes arrays slightly differently (extra commas),
> +    # breaking the exact string match assertion in this test.
> +    "test_non_interactive"
> +  ];

```
$  nom build .#poetryPlugins.poetry-plugin-migrate
this derivation will be built:
  /nix/store/vfj22yvhrzlxd210lr5x65gf5z7ss4pp-python3.14-poetry-plugin-migrate-0.1.1.drv
poetry-plugin-migrate> building '/nix/store/vfj22yvhrzlxd210lr5x65gf5z7ss4pp-python3.14-poetry-plugin-migrate-0.1.1.drv'
poetry-plugin-migrate> Sourcing python-remove-tests-dir-hook
poetry-plugin-migrate> Sourcing python-catch-conflicts-hook.sh
poetry-plugin-migrate> Sourcing python-remove-bin-bytecode-hook.sh
poetry-plugin-migrate> Sourcing pypa-build-hook
poetry-plugin-migrate> Using pypaBuildPhase
poetry-plugin-migrate> Sourcing python-runtime-deps-check-hook
poetry-plugin-migrate> Using pythonRuntimeDepsCheckHook
poetry-plugin-migrate> Sourcing pypa-install-hook
poetry-plugin-migrate> Using pypaInstallPhase
poetry-plugin-migrate> Sourcing python-imports-check-hook.sh
poetry-plugin-migrate> Using pythonImportsCheckPhase
poetry-plugin-migrate> Sourcing python-metadata-check-hook.sh
poetry-plugin-migrate> Using pythonMetadataCheckPhase
poetry-plugin-migrate> Sourcing python-namespaces-hook
poetry-plugin-migrate> Sourcing python-catch-conflicts-hook.sh
poetry-plugin-migrate> Sourcing pytest-check-hook
poetry-plugin-migrate> Using pytestCheckPhase
poetry-plugin-migrate> Running phase: unpackPhase
poetry-plugin-migrate> unpacking source archive /nix/store/s9kmkvn4qajqha8pvd5p3z093n2r3ajw-source
poetry-plugin-migrate> source root is source
poetry-plugin-migrate> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/fixtures/simple-project/simple_project/__main__.py"
poetry-plugin-migrate> Running phase: patchPhase
poetry-plugin-migrate> Running phase: updateAutotoolsGnuConfigScriptsPhase
poetry-plugin-migrate> Running phase: configurePhase
poetry-plugin-migrate> no configure script, doing nothing
poetry-plugin-migrate> Running phase: buildPhase
poetry-plugin-migrate> Executing pypaBuildPhase
poetry-plugin-migrate> Creating a wheel...
poetry-plugin-migrate> pypa build flags: --no-isolation --outdir dist/ --wheel
poetry-plugin-migrate> * Getting build dependencies for wheel...
poetry-plugin-migrate> * Building wheel...
poetry-plugin-migrate> Successfully built poetry_plugin_migrate-0.1.1-py3-none-any.whl
poetry-plugin-migrate> Finished creating a wheel...
poetry-plugin-migrate> Finished executing pypaBuildPhase
poetry-plugin-migrate> Running phase: pythonRuntimeDepsCheckHook
poetry-plugin-migrate> Executing pythonRuntimeDepsCheck
poetry-plugin-migrate> Checking runtime dependencies for poetry_plugin_migrate-0.1.1-py3-none-any.whl
poetry-plugin-migrate> Finished executing pythonRuntimeDepsCheck
poetry-plugin-migrate> Running phase: installPhase
poetry-plugin-migrate> Executing pypaInstallPhase
poetry-plugin-migrate> Successfully installed poetry_plugin_migrate-0.1.1-py3-none-any.whl
poetry-plugin-migrate> Finished executing pypaInstallPhase
poetry-plugin-migrate> Running phase: pythonOutputDistPhase
poetry-plugin-migrate> Executing pythonOutputDistPhase
poetry-plugin-migrate> Finished executing pythonOutputDistPhase
poetry-plugin-migrate> Running phase: fixupPhase
poetry-plugin-migrate> shrinking RPATHs of ELF executables and libraries in /nix/store/y9dc2zx80zbl6mm6cfwcg29kaxk38a85-python3.14-poetry-plugin-migrate-0.1.1
poetry-plugin-migrate> checking for references to /build/ in /nix/store/y9dc2zx80zbl6mm6cfwcg29kaxk38a85-python3.14-poetry-plugin-migrate-0.1.1...
poetry-plugin-migrate> patching script interpreter paths in /nix/store/y9dc2zx80zbl6mm6cfwcg29kaxk38a85-python3.14-poetry-plugin-migrate-0.1.1
poetry-plugin-migrate> stripping (with command strip and flags -S -p) in  /nix/store/y9dc2zx80zbl6mm6cfwcg29kaxk38a85-python3.14-poetry-plugin-migrate-0.1.1/lib
poetry-plugin-migrate> shrinking RPATHs of ELF executables and libraries in /nix/store/vvriwybxrl2jqchgmlz3mpv9b322jlc9-python3.14-poetry-plugin-migrate-0.1.1-dist
poetry-plugin-migrate> checking for references to /build/ in /nix/store/vvriwybxrl2jqchgmlz3mpv9b322jlc9-python3.14-poetry-plugin-migrate-0.1.1-dist...
poetry-plugin-migrate> patching script interpreter paths in /nix/store/vvriwybxrl2jqchgmlz3mpv9b322jlc9-python3.14-poetry-plugin-migrate-0.1.1-dist
poetry-plugin-migrate> Executing pythonRemoveTestsDir
poetry-plugin-migrate> Finished executing pythonRemoveTestsDir
poetry-plugin-migrate> Running phase: installCheckPhase
poetry-plugin-migrate> no Makefile or custom installCheckPhase, doing nothing
poetry-plugin-migrate> Running phase: pythonCatchConflictsPhase
poetry-plugin-migrate> Running phase: pythonRemoveBinBytecodePhase
poetry-plugin-migrate> Running phase: pythonImportsCheckPhase
poetry-plugin-migrate> Executing pythonImportsCheckPhase
poetry-plugin-migrate> Check whether the following modules can be imported: poetry_plugin_migrate
poetry-plugin-migrate> Running phase: pythonMetadataCheckPhase
poetry-plugin-migrate> Executing pythonMetadataCheckPhase
poetry-plugin-migrate> Running phase: pytestCheckPhase
poetry-plugin-migrate> Executing pytestCheckPhase
poetry-plugin-migrate> pytest flags: -m pytest
poetry-plugin-migrate> ============================= test session starts ==============================
poetry-plugin-migrate> platform linux -- Python 3.14.6, pytest-9.1.1, pluggy-1.6.0
poetry-plugin-migrate> rootdir: /build/source
poetry-plugin-migrate> configfile: pyproject.toml
poetry-plugin-migrate> plugins: mock-3.15.1, anyio-4.14.2
poetry-plugin-migrate> collected 4 items                                                              
poetry-plugin-migrate> 
poetry-plugin-migrate> tests/e2e/test_e2e.py ..F.                                               [100%]
poetry-plugin-migrate> 
poetry-plugin-migrate> =================================== FAILURES ===================================
poetry-plugin-migrate> ________________ test_non_interactive[non-interactive-poetry18] ________________
poetry-plugin-migrate> 
poetry-plugin-migrate> application_tester = <cleo.testers.application_tester.ApplicationTester object at 0x7ffff376d310>
poetry-plugin-migrate> pyproject_file = PosixPath('/build/source/tests/fixtures/poetry18/pyproject.toml')
poetry-plugin-migrate> expected_file = PosixPath('/build/source/tests/fixtures/poetry18/pyproject.expected.toml')
poetry-plugin-migrate> 
poetry-plugin-migrate>     @pytest.mark.parametrize("project", ["poetry18", "simple-project"], indirect=True)
poetry-plugin-migrate>     @pytest.mark.parametrize("expected_file", ["non-interactive"], indirect=True)
poetry-plugin-migrate>     def test_non_interactive(
poetry-plugin-migrate>         application_tester: ApplicationTester, pyproject_file: Path, expected_file: Path
poetry-plugin-migrate>     ):
poetry-plugin-migrate>         application_tester.execute("migrate -n --no-backup")
poetry-plugin-migrate>         assert application_tester.status_code == 0
poetry-plugin-migrate> >       assert pyproject_file.read_text() == expected_file.read_text()
poetry-plugin-migrate> E       assert '# This file ... < "4.0"\']\n' == '# This file ... < "4.0"\']\n'
poetry-plugin-migrate> E         
poetry-plugin-migrate> E         Skipping 1020 identical leading characters in diff, use -v to show
poetry-plugin-migrate> E         -  "win32",  python = ">=3.8", source = "private" }, { platform = "darwin"  }, { platform = "linux",  python = ">=3.6,<3.8" }]
poetry-plugin-migrate> E         +  "win32", , python = ">=3.8", source = "private" }, { platform = "darwin"  }, { platform = "linux", , python = ">=3.6,<3.8" }]
poetry-plugin-migrate> E         ?           +                                                                                         +
poetry-plugin-migrate> E         - chocolate = [{ platform = "win32",   source = "private" }, { p...
poetry-plugin-migrate> E         
poetry-plugin-migrate> E         ...Full output truncated (40 lines hidden), use '-vv' to show
poetry-plugin-migrate> 
poetry-plugin-migrate> tests/e2e/test_e2e.py:28: AssertionError
poetry-plugin-migrate> ------------------------------ Captured log call -------------------------------
poetry-plugin-migrate> WARNING  poetry.core.packages.path_dependency:path_dependency.py:83 Path /build/local_package for local-package does not exist
poetry-plugin-migrate> =========================== short test summary info ============================
poetry-plugin-migrate> FAILED tests/e2e/test_e2e.py::test_non_interactive[non-interactive-poetry18] - assert '# This file ... < "4.0"\']\n' == '# This file ... < "4.0"\']\n'
poetry-plugin-migrate> ========================= 1 failed, 3 passed in 0.62s ==========================
error
```
