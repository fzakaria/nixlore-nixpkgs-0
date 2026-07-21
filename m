From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: poetry
Date: Tue, 21 Jul 2026 06:52:13 +0000
Message-ID: <544083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544083
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```
nix shell "github:nixos/nixpkgs/nixos-unstable-small#poetry"
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/338744286

### Relevant log output
```console
=================================== FAILURES ===================================
_________________ test_execute_executes_a_batch_of_operations __________________
[gw2] darwin -- Python 3.14.6 /nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/bin/python3.14

mocker = <pytest_mock.plugin.MockerFixture object at 0x10ac93110>
config = <tests.conftest.Config object at 0x10b6f38c0>
pool = <poetry.repositories.repository_pool.RepositoryPool object at 0x10b2f6ff0>
io = <cleo.io.buffered_io.BufferedIO object at 0x10b2f54f0>
tmp_path = PosixPath('/nix/var/nix/builds/nix-10719-3279330837/pytest-of-_nixbld12/pytest-0/popen-gw2/test_execute_executes_a_batch_0')
env = MockEnv("/nix/var/nix/builds/nix-10719-3279330837/pytest-of-_nixbld12/pytest-0/popen-gw2/test_execute_executes_a_batch_0/.venv")
copy_wheel = <function copy_wheel.<locals>._copy_wheel at 0x10b439010>
fixture_dir = <function fixture_dir.<locals>._fixture_dir at 0x10a951430>

    def test_execute_executes_a_batch_of_operations(
        mocker: MockerFixture,
        config: Config,
        pool: RepositoryPool,
        io: BufferedIO,
        tmp_path: Path,
        env: MockEnv,
        copy_wheel: Callable[[], Path],
        fixture_dir: FixtureDirGetter,
    ) -> None:
        wheel_install = mocker.patch.object(WheelInstaller, "install")
    
        config.merge({"cache-dir": str(tmp_path)})
        artifact_cache = ArtifactCache(cache_dir=config.artifacts_cache_directory)
    
        prepare_spy = mocker.spy(Chef, "_prepare")
        chef = Chef(artifact_cache, env, Factory.create_pool(config))
        chef.set_directory_wheel([copy_wheel(), copy_wheel()])
        chef.set_sdist_wheel(copy_wheel())
    
        io.set_verbosity(Verbosity.VERY_VERBOSE)
    
        executor = Executor(env, pool, config, io)
        executor._chef = chef
    
        file_package = Package(
            "demo",
            "0.1.0",
            source_type="file",
            source_url=(fixture_dir("distributions") / "demo-0.1.0-py2.py3-none-any.whl")
            .resolve()
            .as_posix(),
        )
    
        directory_package = Package(
            "simple-project",
            "1.2.3",
            source_type="directory",
            source_url=fixture_dir("simple_project").resolve().as_posix(),
        )
    
        git_package = Package(
            "demo",
            "0.1.0",
            source_type="git",
            source_reference="master",
            source_url="https://github.com/demo/demo.git",
            develop=True,
        )
    
        return_code = executor.execute(
            [
                Install(Package("pytest", "3.5.1")),
                Uninstall(Package("attrs", "17.4.0")),
                Update(Package("requests", "2.18.3"), Package("requests", "2.18.4")),
                Update(Package("pytest", "3.5.1"), Package("pytest", "3.5.0")),
                Uninstall(Package("clikit", "0.2.3")).skip("Not currently installed"),
                Install(file_package),
                Install(directory_package),
                Install(git_package),
            ]
        )
    
        expected = f"""
    Package operations: 4 installs, 2 updates, 1 removal
    
      - Installing pytest (3.5.1)
      - Removing attrs (17.4.0)
      - Updating requests (2.18.3 -> 2.18.4)
      - Downgrading pytest (3.5.1 -> 3.5.0)
      - Installing demo (0.1.0 {file_package.source_url})
      - Installing simple-project (1.2.3 {directory_package.source_url})
      - Installing demo (0.1.0 master)
    """
    
        expected_lines = set(expected.splitlines())
        output_lines = set(io.fetch_output().splitlines())
>       assert output_lines == expected_lines
E       assert {'', '       ...ackage)', ...} == {'', '  - Dow...roject)', ...}
E         
E         Extra items in the left set:
E         '  4  /nix/store/bx9i2pq72s7x0p14sb0vl4ddnrns52h2-python3.14-poetry-2.4.1/lib/python3.14/site-packages/poetry/installation/executor.py:459 in run_pip'
E         '       self._env.run_pip(*args, **kwargs)'
E         '       result: int = getattr(self, f"_execute_{method}")(operation)'
E         '      164│         wheel = get_embed_wheel('
E         '  Stack trace:'...
E         
E         ...Full output truncated (32 lines hidden), use '-vv' to show

/nix/var/nix/builds/nix-10719-3279330837/source/tests/installation/test_executor.py:270: AssertionError
______ test_execute_prints_warning_for_yanked_package[operations1-False] _______
[gw2] darwin -- Python 3.14.6 /nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/bin/python3.14

config = <tests.conftest.Config object at 0x10b7ac1a0>
pool = <poetry.repositories.repository_pool.RepositoryPool object at 0x10b8b7170>
io = <cleo.io.buffered_io.BufferedIO object at 0x10b8b4590>
tmp_path = PosixPath('/nix/var/nix/builds/nix-10719-3279330837/pytest-of-_nixbld12/pytest-0/popen-gw2/test_execute_prints_warning_fo1')
env = MockEnv("/nix/var/nix/builds/nix-10719-3279330837/pytest-of-_nixbld12/pytest-0/popen-gw2/test_execute_prints_warning_fo1/.venv")
operations = [<Uninstall black (21.11b0)>, <Uninstall pytest (3.5.1)>]
has_warning = False

    @pytest.mark.parametrize(
        "operations, has_warning",
        [
            (
                [Install(Package("black", "21.11b0")), Install(Package("pytest", "3.5.1"))],
                True,
            ),
            (
                [
                    Uninstall(Package("black", "21.11b0")),
                    Uninstall(Package("pytest", "3.5.1")),
                ],
                False,
            ),
            (
                [
                    Update(Package("black", "19.10b0"), Package("black", "21.11b0")),
                    Update(Package("pytest", "3.5.0"), Package("pytest", "3.5.1")),
                ],
                True,
            ),
        ],
    )
    def test_execute_prints_warning_for_yanked_package(
        config: Config,
        pool: RepositoryPool,
        io: BufferedIO,
        tmp_path: Path,
        env: MockEnv,
        operations: list[Operation],
        has_warning: bool,
    ) -> None:
        config.merge({"cache-dir": str(tmp_path)})
    
        executor = Executor(env, pool, config, io)
    
        return_code = executor.execute(operations)
    
        expected = (
            "Warning: The file chosen for install of black 21.11b0 "
            "(black-21.11b0-py3-none-any.whl) is yanked. Reason for being yanked: "
            "Broken regex dependency. Use 21.11b1 instead."
        )
        output = io.fetch_output()
        error = io.fetch_error()
>       assert return_code == 0, f"\noutput: {output}\nerror: {error}\n"
E       AssertionError: 
E         output: 
E         Package operations: 0 installs, 0 updates, 2 removals
E         
E           - Removing black (21.11b0)
E         
E           RuntimeError
E         
E           embedded pip wheel not found
E         
E           at /nix/store/bx9i2pq72s7x0p14sb0vl4ddnrns52h2-python3.14-poetry-2.4.1/lib/python3.14/site-packages/poetry/utils/env/base_env.py:168 in get_embedded_wheel
E               164│         wheel = get_embed_wheel(
E               165│             distribution, f"{self.version_info[0]}.{self.version_info[1]}"
E               166│         )
E               167│         if wheel is None:
E             → 168│             raise RuntimeError(f"embedded {distribution} wheel not found")
E               169│         return wheel.path
E               170│ 
E               171│     @property
E               172│     def pip_embedded(self) -> Path:
E         
E         Cannot install black.
E         
E         
E         error: 
E         
E       assert 1 == 0

/nix/var/nix/builds/nix-10719-3279330837/source/tests/installation/test_executor.py:496: AssertionError
_______ test_execute_prints_warning_for_yanked_package[operations2-True] _______
[gw2] darwin -- Python 3.14.6 /nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/bin/python3.14

config = <tests.conftest.Config object at 0x10b8d0910>
pool = <poetry.repositories.repository_pool.RepositoryPool object at 0x10b8011f0>
io = <cleo.io.buffered_io.BufferedIO object at 0x10b801430>
tmp_path = PosixPath('/nix/var/nix/builds/nix-10719-3279330837/pytest-of-_nixbld12/pytest-0/popen-gw2/test_execute_prints_warning_fo2')
env = MockEnv("/nix/var/nix/builds/nix-10719-3279330837/pytest-of-_nixbld12/pytest-0/popen-gw2/test_execute_prints_warning_fo2/.venv")
operations = [<Update black (19.10b0) to black (21.11b0)>, <Update pytest (3.5.0) to pytest (3.5.1)>]
has_warning = True

    @pytest.mark.parametrize(
        "operations, has_warning",
        [
            (
                [Install(Package("black", "21.11b0")), Install(Package("pytest", "3.5.1"))],
                True,
            ),
            (
                [
                    Uninstall(Package("black", "21.11b0")),
                    Uninstall(Package("pytest", "3.5.1")),
                ],
                False,
            ),
            (
                [
                    Update(Package("black", "19.10b0"), Package("black", "21.11b0")),
                    Update(Package("pytest", "3.5.0"), Package("pytest", "3.5.1")),
                ],
                True,
            ),
        ],
    )
    def test_execute_prints_warning_for_yanked_package(
        config: Config,
        pool: RepositoryPool,
        io: BufferedIO,
        tmp_path: Path,
        env: MockEnv,
        operations: list[Operation],
        has_warning: bool,
    ) -> None:
        config.merge({"cache-dir": str(tmp_path)})
    
        executor = Executor(env, pool, config, io)
    
        return_code = executor.execute(operations)
    
        expected = (
            "Warning: The file chosen for install of black 21.11b0 "
            "(black-21.11b0-py3-none-any.whl) is yanked. Reason for being yanked: "
            "Broken regex dependency. Use 21.11b1 instead."
        )
        output = io.fetch_output()
        error = io.fetch_error()
>       assert return_code == 0, f"\noutput: {output}\nerror: {error}\n"
E       AssertionError: 
E         output: 
E         Package operations: 0 installs, 2 updates, 0 removals
E         
E           - Updating black (19.10b0 -> 21.11b0)
E           - Updating pytest (3.5.0 -> 3.5.1)
E         
E           RuntimeError
E         
E           embedded pip wheel not found
E         
E           at /nix/store/bx9i2pq72s7x0p14sb0vl4ddnrns52h2-python3.14-poetry-2.4.1/lib/python3.14/site-packages/poetry/utils/env/base_env.py:168 in get_embedded_wheel
E               164│         wheel = get_embed_wheel(
E               165│             distribution, f"{self.version_info[0]}.{self.version_info[1]}"
E               166│         )
E               167│         if wheel is None:
E             → 168│             raise RuntimeError(f"embedded {distribution} wheel not found")
E               169│         return wheel.path
E               170│ 
E               171│     @property
E               172│     def pip_embedded(self) -> Path:
E         
E         Cannot install black.
E         
E         
E           RuntimeError
E         
E           embedded pip wheel not found
E         
E           at /nix/store/bx9i2pq72s7x0p14sb0vl4ddnrns52h2-python3.14-poetry-2.4.1/lib/python3.14/site-packages/poetry/utils/env/base_env.py:168 in get_embedded_wheel
E               164│         wheel = get_embed_wheel(
E               165│             distribution, f"{self.version_info[0]}.{self.version_info[1]}"
E               166│         )
E               167│         if wheel is None:
E             → 168│             raise RuntimeError(f"embedded {distribution} wheel not found")
E               169│         return wheel.path
E               170│ 
E               171│     @property
E               172│     def pip_embedded(self) -> Path:
E         
E         Cannot install pytest.
E         
E         
E         error: <warning>Warning: The file chosen for install of black 21.11b0 (black-21.11b0-py3-none-any.whl) is yanked. Reason for being yanked: Broken regex dependency. Use 21.11b1 instead.
E         
E         
E       assert 1 == 0

/nix/var/nix/builds/nix-10719-3279330837/source/tests/installation/test_executor.py:496: AssertionError
=============================== warnings summary ===============================
../../../../../store/7g7j1rsp7w15yzbcsk75x9y58vfhr4fw-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
../../../../../store/7g7j1rsp7w15yzbcsk75x9y58vfhr4fw-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
../../../../../store/7g7j1rsp7w15yzbcsk75x9y58vfhr4fw-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
../../../../../store/7g7j1rsp7w15yzbcsk75x9y58vfhr4fw-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
../../../../../store/7g7j1rsp7w15yzbcsk75x9y58vfhr4fw-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
../../../../../store/7g7j1rsp7w15yzbcsk75x9y58vfhr4fw-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
../../../../../store/7g7j1rsp7w15yzbcsk75x9y58vfhr4fw-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
../../../../../store/7g7j1rsp7w15yzbcsk75x9y58vfhr4fw-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
  /nix/store/7g7j1rsp7w15yzbcsk75x9y58vfhr4fw-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
  Test: tests/repositories/test_repository_pool.py::test_repository_from_single_repo_pool, argvalues type: generator
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [3] tests/console/commands/env/test_activate.py:59: Only Windows shells
SKIPPED [1] tests/console/commands/test_run.py:158: Poetry only installs CMD script files for console scripts of editable dependencies on Windows
SKIPPED [1] tests/console/commands/test_sync.py:26: Only relevant for `poetry install`
SKIPPED [1] tests/installation/test_executor.py:506: https://github.com/python-poetry/poetry/issues/7983
SKIPPED [1] tests/console/commands/self/test_sync.py:26: Only relevant for `poetry self install`
SKIPPED [19] tests/utils/test_compat.py:43: Windows paths
SKIPPED [1] tests/utils/test_python_manager.py:104: Windows only
SKIPPED [1] tests/vcs/git/test_system.py:32: These tests requires git cli
SKIPPED [1] tests/vcs/git/test_system.py:37: These tests requires git cli
SKIPPED [1] tests/vcs/git/test_system.py:43: These tests requires git cli
SKIPPED [1] tests/vcs/git/test_system.py:48: These tests requires git cli
FAILED tests/installation/test_executor.py::test_execute_executes_a_batch_of_operations - assert {'', '       ...ackage)', ...} == {'', '  - Dow...roject)', ...}
FAILED tests/installation/test_executor.py::test_execute_prints_warning_for_yanked_package[operations1-False] - AssertionError: 
FAILED tests/installation/test_executor.py::test_execute_prints_warning_for_yanked_package[operations2-True] - AssertionError: 
=========== 3 failed, 3065 passed, 31 skipped, 8 warnings in 59.20s ============
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/01680ays7yvli9alxr8dlqg6yyadyg2q-source`

### Notify maintainers

@jbaum98 @dotlambda

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544083
