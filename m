From: "mystreamer" <mystreamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.pytask
Date: Sat, 15 Nov 2025 12:27:39 +0000
Message-ID: <461901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461901
X-GitHub-Login: mystreamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build the package: `nix-build -A python313Packages.pytask`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/313226555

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
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/yg6m7slbfxyzcsrcmfjx2v5blng901sp-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
Running phase: patchPhase
applying patch /nix/store/gjbfxr1nsy8s0sysjgwxrbsz1grv6a2w-dont-use-uv-in-tests.patch
patching file tests/test_capture.py
patching file tests/test_config.py
patching file tests/test_dag_command.py
Hunk #1 succeeded at 95 (offset 3 lines).
patching file tests/test_execute.py
patching file tests/test_hook_module.py
patching file tests/test_task.py
patching file tests/test_warnings.py
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.5.5
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pytask-0.5.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pytask-0.5.5-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed pytask-0.5.5-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/sv4zcy07rc62rq3ac9dbhs9j7ilkfvq1-python3.12-pytask-0.5.5
checking for references to /build/ in /nix/store/sv4zcy07rc62rq3ac9dbhs9j7ilkfvq1-python3.12-pytask-0.5.5...
patching script interpreter paths in /nix/store/sv4zcy07rc62rq3ac9dbhs9j7ilkfvq1-python3.12-pytask-0.5.5
stripping (with command strip and flags -S -p) in  /nix/store/sv4zcy07rc62rq3ac9dbhs9j7ilkfvq1-python3.12-pytask-0.5.5/lib /nix/store/sv4zcy07rc62rq3ac9dbhs9j7ilkfvq1-python3.12-pytask-0.5.5/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/zgrhx0h96ackb5pzdsf0n0iwc6p9rglz-python3.12-pytask-0.5.5-dist
checking for references to /build/ in /nix/store/zgrhx0h96ackb5pzdsf0n0iwc6p9rglz-python3.12-pytask-0.5.5-dist...
patching script interpreter paths in /nix/store/zgrhx0h96ackb5pzdsf0n0iwc6p9rglz-python3.12-pytask-0.5.5-dist
Rewriting #!/nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12 to #!/nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12
wrapping `/nix/store/sv4zcy07rc62rq3ac9dbhs9j7ilkfvq1-python3.12-pytask-0.5.5/bin/pytask'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_download_file\)\ and\ not\ \(test_more_nested_pytree_and_python_node_as_return_with_names\)\ and\ not\ \(test_pytask_on_a_module_that_uses_the_functional_api\)\ and\ not\ \(test_pdb_interaction_capturing_twice\)\ and\ not\ \(test_pdb_interaction_capturing_simple\) --numprocesses=2
============================= test session starts ==============================
platform linux -- Python 3.12.12, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
testpaths: src, tests
plugins: nbmake-1.5.4, xdist-3.8.0, syrupy-5.0.0
2 workers [859 items]  m
......................FFFF...FF..FFFFF...................s.............. [  8%]
........................................................................ [ 16%]
............................................sssssssssssssss............. [ 25%]
............x.............s............................................s [ 33%]
........................................................................ [ 41%]
........................................................................ [ 50%]
........................................................................ [ 58%]
........................................................................ [ 67%]
......s.ssssss...................................................s...... [ 75%]
........................................................................ [ 83%]
........................................................................ [ 92%]
............................................FFFF...................      [100%]
=================================== FAILURES ===================================
________________________ test_help_pages[commands1--h] _________________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

runner = <tests.conftest.CustomCliRunner object at 0xffffede8e4b0>
commands = ('build',), help_option = '-h'

    @pytest.mark.parametrize("help_option", ["-h", "--help"])
    @pytest.mark.parametrize(
        "commands",
        [
            (),
            ("build",),
            ("clean",),
            ("collect",),
            ("dag",),
            ("markers",),
            ("profile",),
        ],
    )
    def test_help_pages(runner, commands, help_option):
        result = runner.invoke(cli, [*commands, help_option])
>       assert result.exit_code == ExitCode.OK
E       AssertionError: assert 1 == <ExitCode.OK: 0>
E        +  where 1 = <Result TypeError('sequence item 0: expected str instance, CaptureMethod found')>.exit_code
E        +  and   <ExitCode.OK: 0> = ExitCode.OK

tests/test_cli.py:31: AssertionError
______________________ test_help_pages[commands1---help] _______________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

runner = <tests.conftest.CustomCliRunner object at 0xffffedef6150>
commands = ('build',), help_option = '--help'

    @pytest.mark.parametrize("help_option", ["-h", "--help"])
    @pytest.mark.parametrize(
        "commands",
        [
            (),
            ("build",),
            ("clean",),
            ("collect",),
            ("dag",),
            ("markers",),
            ("profile",),
        ],
    )
    def test_help_pages(runner, commands, help_option):
        result = runner.invoke(cli, [*commands, help_option])
>       assert result.exit_code == ExitCode.OK
E       AssertionError: assert 1 == <ExitCode.OK: 0>
E        +  where 1 = <Result TypeError('sequence item 0: expected str instance, CaptureMethod found')>.exit_code
E        +  and   <ExitCode.OK: 0> = ExitCode.OK

tests/test_cli.py:31: AssertionError
________________________ test_help_pages[commands2--h] _________________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

runner = <tests.conftest.CustomCliRunner object at 0xffffedeecfb0>
commands = ('clean',), help_option = '-h'

    @pytest.mark.parametrize("help_option", ["-h", "--help"])
    @pytest.mark.parametrize(
        "commands",
        [
            (),
            ("build",),
            ("clean",),
            ("collect",),
            ("dag",),
            ("markers",),
            ("profile",),
        ],
    )
    def test_help_pages(runner, commands, help_option):
        result = runner.invoke(cli, [*commands, help_option])
>       assert result.exit_code == ExitCode.OK
E       AssertionError: assert 1 == <ExitCode.OK: 0>
E        +  where 1 = <Result TypeError('sequence item 0: expected str instance, _CleanMode found')>.exit_code
E        +  and   <ExitCode.OK: 0> = ExitCode.OK

tests/test_cli.py:31: AssertionError
______________________ test_help_pages[commands2---help] _______________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

runner = <tests.conftest.CustomCliRunner object at 0xffffedef52e0>
commands = ('clean',), help_option = '--help'

    @pytest.mark.parametrize("help_option", ["-h", "--help"])
    @pytest.mark.parametrize(
        "commands",
        [
            (),
            ("build",),
            ("clean",),
            ("collect",),
            ("dag",),
            ("markers",),
            ("profile",),
        ],
    )
    def test_help_pages(runner, commands, help_option):
        result = runner.invoke(cli, [*commands, help_option])
>       assert result.exit_code == ExitCode.OK
E       AssertionError: assert 1 == <ExitCode.OK: 0>
E        +  where 1 = <Result TypeError('sequence item 0: expected str instance, _CleanMode found')>.exit_code
E        +  and   <ExitCode.OK: 0> = ExitCode.OK

tests/test_cli.py:31: AssertionError
________________________ test_help_pages[commands4--h] _________________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

runner = <tests.conftest.CustomCliRunner object at 0xffffedef7860>
commands = ('dag',), help_option = '-h'

    @pytest.mark.parametrize("help_option", ["-h", "--help"])
    @pytest.mark.parametrize(
        "commands",
        [
            (),
            ("build",),
            ("clean",),
            ("collect",),
            ("dag",),
            ("markers",),
            ("profile",),
        ],
    )
    def test_help_pages(runner, commands, help_option):
        result = runner.invoke(cli, [*commands, help_option])
>       assert result.exit_code == ExitCode.OK
E       AssertionError: assert 1 == <ExitCode.OK: 0>
E        +  where 1 = <Result TypeError('sequence item 0: expected str instance, _RankDirection found')>.exit_code
E        +  and   <ExitCode.OK: 0> = ExitCode.OK

tests/test_cli.py:31: AssertionError
______________________ test_help_pages[commands4---help] _______________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

runner = <tests.conftest.CustomCliRunner object at 0xffffedf4ef00>
commands = ('dag',), help_option = '--help'

    @pytest.mark.parametrize("help_option", ["-h", "--help"])
    @pytest.mark.parametrize(
        "commands",
        [
            (),
            ("build",),
            ("clean",),
            ("collect",),
            ("dag",),
            ("markers",),
            ("profile",),
        ],
    )
    def test_help_pages(runner, commands, help_option):
        result = runner.invoke(cli, [*commands, help_option])
>       assert result.exit_code == ExitCode.OK
E       AssertionError: assert 1 == <ExitCode.OK: 0>
E        +  where 1 = <Result TypeError('sequence item 0: expected str instance, _RankDirection found')>.exit_code
E        +  and   <ExitCode.OK: 0> = ExitCode.OK

tests/test_cli.py:31: AssertionError
________________________ test_help_pages[commands6--h] _________________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

runner = <tests.conftest.CustomCliRunner object at 0xffffede8dee0>
commands = ('profile',), help_option = '-h'

    @pytest.mark.parametrize("help_option", ["-h", "--help"])
    @pytest.mark.parametrize(
        "commands",
        [
            (),
            ("build",),
            ("clean",),
            ("collect",),
            ("dag",),
            ("markers",),
            ("profile",),
        ],
    )
    def test_help_pages(runner, commands, help_option):
        result = runner.invoke(cli, [*commands, help_option])
>       assert result.exit_code == ExitCode.OK
E       AssertionError: assert 1 == <ExitCode.OK: 0>
E        +  where 1 = <Result TypeError('sequence item 0: expected str instance, _ExportFormats found')>.exit_code
E        +  and   <ExitCode.OK: 0> = ExitCode.OK

tests/test_cli.py:31: AssertionError
______________________ test_help_pages[commands6---help] _______________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

runner = <tests.conftest.CustomCliRunner object at 0xffffedef1760>
commands = ('profile',), help_option = '--help'

    @pytest.mark.parametrize("help_option", ["-h", "--help"])
    @pytest.mark.parametrize(
        "commands",
        [
            (),
            ("build",),
            ("clean",),
            ("collect",),
            ("dag",),
            ("markers",),
            ("profile",),
        ],
    )
    def test_help_pages(runner, commands, help_option):
        result = runner.invoke(cli, [*commands, help_option])
>       assert result.exit_code == ExitCode.OK
E       AssertionError: assert 1 == <ExitCode.OK: 0>
E        +  where 1 = <Result TypeError('sequence item 0: expected str instance, _ExportFormats found')>.exit_code
E        +  and   <ExitCode.OK: 0> = ExitCode.OK

tests/test_cli.py:31: AssertionError
____________________ test_help_texts_are_modified_by_config ____________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

runner = <tests.conftest.CustomCliRunner object at 0xffffedeef740>
tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw1/test_help_texts_are_modified_b0')

    def test_help_texts_are_modified_by_config(runner, tmp_path):
        tmp_path.joinpath("pyproject.toml").write_text(
            '[tool.pytask.ini_options]\nshow_capture = "stdout"'
        )
    
        result = runner.invoke(
            cli,
            ["build", "--help", "--config", tmp_path.joinpath("pyproject.toml").as_posix()],
        )
    
>       assert "[default: stdout]" in result.output
E       AssertionError: assert '[default: stdout]' in '                                 pytask v0.5.5                                  \n                                   ...                    \nUsage: pytask build [OPTIONS] [PATHS]\n\nCollect tasks, execute them and report the results.\n\n'
E        +  where '                                 pytask v0.5.5                                  \n                                   ...                    \nUsage: pytask build [OPTIONS] [PATHS]\n\nCollect tasks, execute them and report the results.\n\n' = <Result TypeError('sequence item 0: expected str instance, CaptureMethod found')>.output

tests/test_cli.py:44: AssertionError
___________________ test_choices_are_displayed_in_help_page ____________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

runner = <tests.conftest.CustomCliRunner object at 0xffffedef0110>

    def test_choices_are_displayed_in_help_page(runner):
        result = runner.invoke(cli, ["build", "--help"])
>       assert "[no|stdout|stderr|all]" in result.output
E       AssertionError: assert '[no|stdout|stderr|all]' in '                                 pytask v0.5.5                                  \n                                   ...                    \nUsage: pytask build [OPTIONS] [PATHS]\n\nCollect tasks, execute them and report the results.\n\n'
E        +  where '                                 pytask v0.5.5                                  \n                                   ...                    \nUsage: pytask build [OPTIONS] [PATHS]\n\nCollect tasks, execute them and report the results.\n\n' = <Result TypeError('sequence item 0: expected str instance, CaptureMethod found')>.output

tests/test_click.py:14: AssertionError
_________________________ test_defaults_are_displayed __________________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

runner = <tests.conftest.CustomCliRunner object at 0xffffedeeeba0>

    def test_defaults_are_displayed(runner):
        result = runner.invoke(cli, ["build", "--help"])
>       assert "[default: all]" in result.output
E       AssertionError: assert '[default: all]' in '                                 pytask v0.5.5                                  \n                                   ...                    \nUsage: pytask build [OPTIONS] [PATHS]\n\nCollect tasks, execute them and report the results.\n\n'
E        +  where '                                 pytask v0.5.5                                  \n                                   ...                    \nUsage: pytask build [OPTIONS] [PATHS]\n\nCollect tasks, execute them and report the results.\n\n' = <Result TypeError('sequence item 0: expected str instance, CaptureMethod found')>.output

tests/test_click.py:20: AssertionError
_______________________ test_add_new_hook_via_cli[True] ________________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw1/test_add_new_hook_via_cli_True0')
module_name = True

    @pytest.mark.parametrize("module_name", [True, False])
    def test_add_new_hook_via_cli(tmp_path, module_name):
        hooks = """
        import click
        from pytask import hookimpl
    
        @hookimpl
        def pytask_extend_command_line_interface(cli):
            print("Hello World!")
            cli.commands["build"].params.append(click.Option(["--new-option"]))
        """
        tmp_path.joinpath("hooks").mkdir()
        tmp_path.joinpath("hooks", "hooks.py").write_text(textwrap.dedent(hooks))
    
        if module_name:
            args = (
                "python",
                "-m",
                "pytask",
                "build",
                "--hook-module",
                "hooks.hooks",
                "--help",
            )
        else:
            args = (
                "pytask",
                "build",
                "--hook-module",
                "hooks/hooks.py",
                "--help",
            )
    
        result = run_in_subprocess(args, cwd=tmp_path)
>       assert result.exit_code == ExitCode.OK
E       AssertionError: assert 1 == <ExitCode.OK: 0>
E        +  where 1 = Result(exit_code=1, stdout='Hello World!\n                                 pytask v0.5.5                              ...               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^\nTypeError: sequence item 0: expected str instance, CaptureMethod found\n').exit_code
E        +  and   <ExitCode.OK: 0> = ExitCode.OK

tests/test_hook_module.py:46: AssertionError
_______________________ test_add_new_hook_via_cli[False] _______________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw1/test_add_new_hook_via_cli_Fals0')
module_name = False

    @pytest.mark.parametrize("module_name", [True, False])
    def test_add_new_hook_via_cli(tmp_path, module_name):
        hooks = """
        import click
        from pytask import hookimpl
    
        @hookimpl
        def pytask_extend_command_line_interface(cli):
            print("Hello World!")
            cli.commands["build"].params.append(click.Option(["--new-option"]))
        """
        tmp_path.joinpath("hooks").mkdir()
        tmp_path.joinpath("hooks", "hooks.py").write_text(textwrap.dedent(hooks))
    
        if module_name:
            args = (
                "python",
                "-m",
                "pytask",
                "build",
                "--hook-module",
                "hooks.hooks",
                "--help",
            )
        else:
            args = (
                "pytask",
                "build",
                "--hook-module",
                "hooks/hooks.py",
                "--help",
            )
    
        result = run_in_subprocess(args, cwd=tmp_path)
>       assert result.exit_code == ExitCode.OK
E       AssertionError: assert 1 == <ExitCode.OK: 0>
E        +  where 1 = Result(exit_code=1, stdout='Hello World!\n                                 pytask v0.5.5                              ...               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^\nTypeError: sequence item 0: expected str instance, CaptureMethod found\n').exit_code
E        +  and   <ExitCode.OK: 0> = ExitCode.OK

tests/test_hook_module.py:46: AssertionError
______________________ test_add_new_hook_via_config[True] ______________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw1/test_add_new_hook_via_config_T0')
module_name = True

    @pytest.mark.parametrize("module_name", [True, False])
    def test_add_new_hook_via_config(tmp_path, module_name):
        tmp_path.joinpath("pyproject.toml").write_text(
            "[tool.pytask.ini_options]\nhook_module = ['hooks/hooks.py']"
        )
    
        hooks = """
        import click
        from pytask import hookimpl
    
        @hookimpl
        def pytask_extend_command_line_interface(cli):
            cli.commands["build"].params.append(click.Option(["--new-option"]))
        """
        tmp_path.joinpath("hooks").mkdir()
        tmp_path.joinpath("hooks", "hooks.py").write_text(textwrap.dedent(hooks))
    
        if module_name:
            args = (
                "python",
                "-m",
                "pytask",
                "build",
                "--help",
            )
        else:
            args = ("pytask", "build", "--help")
    
        result = run_in_subprocess(args, cwd=tmp_path)
>       assert result.exit_code == ExitCode.OK
E       AssertionError: assert 1 == <ExitCode.OK: 0>
E        +  where 1 = Result(exit_code=1, stdout='                                 pytask v0.5.5                                  \n        ...               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^\nTypeError: sequence item 0: expected str instance, CaptureMethod found\n').exit_code
E        +  and   <ExitCode.OK: 0> = ExitCode.OK

tests/test_hook_module.py:79: AssertionError
_____________________ test_add_new_hook_via_config[False] ______________________
[gw1] linux -- Python 3.12.12 /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw1/test_add_new_hook_via_config_F0')
module_name = False

    @pytest.mark.parametrize("module_name", [True, False])
    def test_add_new_hook_via_config(tmp_path, module_name):
        tmp_path.joinpath("pyproject.toml").write_text(
            "[tool.pytask.ini_options]\nhook_module = ['hooks/hooks.py']"
        )
    
        hooks = """
        import click
        from pytask import hookimpl
    
        @hookimpl
        def pytask_extend_command_line_interface(cli):
            cli.commands["build"].params.append(click.Option(["--new-option"]))
        """
        tmp_path.joinpath("hooks").mkdir()
        tmp_path.joinpath("hooks", "hooks.py").write_text(textwrap.dedent(hooks))
    
        if module_name:
            args = (
                "python",
                "-m",
                "pytask",
                "build",
                "--help",
            )
        else:
            args = ("pytask", "build", "--help")
    
        result = run_in_subprocess(args, cwd=tmp_path)
>       assert result.exit_code == ExitCode.OK
E       AssertionError: assert 1 == <ExitCode.OK: 0>
E        +  where 1 = Result(exit_code=1, stdout='                                 pytask v0.5.5                                  \n        ...               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^\nTypeError: sequence item 0: expected str instance, CaptureMethod found\n').exit_code
E        +  and   <ExitCode.OK: 0> = ExitCode.OK

tests/test_hook_module.py:79: AssertionError
=============================== warnings summary ===============================
tests/test_data_catalog.py: 1 warning
tests/test_debugging.py: 14 warnings
  /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/lib/python3.12/pty.py:95: DeprecationWarning: This process (pid=414) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_cli.py::test_help_pages[commands1--h] - AssertionError: assert 1 == <ExitCode.OK: 0>
FAILED tests/test_cli.py::test_help_pages[commands1---help] - AssertionError: assert 1 == <ExitCode.OK: 0>
FAILED tests/test_cli.py::test_help_pages[commands2--h] - AssertionError: assert 1 == <ExitCode.OK: 0>
FAILED tests/test_cli.py::test_help_pages[commands2---help] - AssertionError: assert 1 == <ExitCode.OK: 0>
FAILED tests/test_cli.py::test_help_pages[commands4--h] - AssertionError: assert 1 == <ExitCode.OK: 0>
FAILED tests/test_cli.py::test_help_pages[commands4---help] - AssertionError: assert 1 == <ExitCode.OK: 0>
FAILED tests/test_cli.py::test_help_pages[commands6--h] - AssertionError: assert 1 == <ExitCode.OK: 0>
FAILED tests/test_cli.py::test_help_pages[commands6---help] - AssertionError: assert 1 == <ExitCode.OK: 0>
FAILED tests/test_cli.py::test_help_texts_are_modified_by_config - AssertionError: assert '[default: stdout]' in '                            ...
FAILED tests/test_click.py::test_choices_are_displayed_in_help_page - AssertionError: assert '[no|stdout|stderr|all]' in '                       ...
FAILED tests/test_click.py::test_defaults_are_displayed - AssertionError: assert '[default: all]' in '                               ...
FAILED tests/test_hook_module.py::test_add_new_hook_via_cli[True] - AssertionError: assert 1 == <ExitCode.OK: 0>
FAILED tests/test_hook_module.py::test_add_new_hook_via_cli[False] - AssertionError: assert 1 == <ExitCode.OK: 0>
FAILED tests/test_hook_module.py::test_add_new_hook_via_config[True] - AssertionError: assert 1 == <ExitCode.OK: 0>
FAILED tests/test_hook_module.py::test_add_new_hook_via_config[False] - AssertionError: assert 1 == <ExitCode.OK: 0>
= 15 failed, 817 passed, 26 skipped, 1 xfailed, 15 warnings in 60.66s (0:01:00) =
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251112.91c9a64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/yff8cp4mrjrf71i1g9llxqpip8a6sfyj-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461901
