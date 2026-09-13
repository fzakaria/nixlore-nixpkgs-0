From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: emborg
Date: Sun, 13 Sep 2026 22:46:59 +0000
Message-ID: <563026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563026
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A emborg

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345087412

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
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/zxlg2nyskbnrdyrsizb0qppkclcma9zj-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
patching script interpreter paths in .
./clean: interpreter directive changed from "#!/bin/sh" to "/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh"
./bu: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3"
./od: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3"
./tests/clean: interpreter directive changed from "#!/bin/sh" to "/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh"
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
[1m[92mSuccessfully built [4memborg-1.43-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for emborg-1.43-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed emborg-1.43-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/inypiv2mdbzzvvmx0y96lqjwngry1r3k-python3.14-emborg-1.43
checking for references to /build/ in /nix/store/inypiv2mdbzzvvmx0y96lqjwngry1r3k-python3.14-emborg-1.43...
patching script interpreter paths in /nix/store/inypiv2mdbzzvvmx0y96lqjwngry1r3k-python3.14-emborg-1.43
stripping (with command strip and flags -S -p) in /nix/store/inypiv2mdbzzvvmx0y96lqjwngry1r3k-python3.14-emborg-1.43/lib /nix/store/inypiv2mdbzzvvmx0y96lqjwngry1r3k-python3.14-emborg-1.43/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/fgik04k2sldn9xpsvy558bj8h9g4bvp6-python3.14-emborg-1.43-dist
checking for references to /build/ in /nix/store/fgik04k2sldn9xpsvy558bj8h9g4bvp6-python3.14-emborg-1.43-dist...
patching script interpreter paths in /nix/store/fgik04k2sldn9xpsvy558bj8h9g4bvp6-python3.14-emborg-1.43-dist
Rewriting #!/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14 to #!/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7
wrapping `/nix/store/inypiv2mdbzzvvmx0y96lqjwngry1r3k-python3.14-emborg-1.43/bin/emborg-overdue'...
Rewriting #!/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14 to #!/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7
wrapping `/nix/store/inypiv2mdbzzvvmx0y96lqjwngry1r3k-python3.14-emborg-1.43/bin/emborg'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: emborg
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 112 items                                                            [0m

tests/test_emborg.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m [ 45%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[31mF[0m[31mF[0m[31mF[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[31m            [100%][0m

=================================== FAILURES ===================================
[31m[1m_________________________ test_emborg_with_configs[93] _________________________[0m

initialize_configs = Info(
    borg_version=(1, 4, 5),
    fuse_is_missing=True,
)
name = 'bathmat'
args = '--quiet --config test8 extract -f configs.symlink/subdir/file'
expected = {'exit_status': 0, 'output': ''}, expected_type = ''
cmp_dirs = 'STARTING_CONFIGS/subdir ./⟪EMBORG⟫/tests/configs/subdir'
remove = 'configs/subdir/file', dependencies = ''

    [0m[37m@parametrize[39;49;00m([90m[39;49;00m
        path = [33mf[39;49;00m[33m'[39;49;00m[33m{[39;49;00mtests_dir[33m}[39;49;00m[33m/test-cases.nt[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
        key = [33m'[39;49;00m[33memborg with configs[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
        schema = emborg_schema[90m[39;49;00m
    )[90m[39;49;00m
    [94mdef[39;49;00m[90m [39;49;00m[92mtest_emborg_with_configs[39;49;00m([90m[39;49;00m
        initialize_configs,[90m[39;49;00m
        name, args, expected, expected_type, cmp_dirs, remove, dependencies[90m[39;49;00m
    ):[90m[39;49;00m
        skip_test_if_missing_dependencies(initialize_configs, dependencies)[90m[39;49;00m
        [94mwith[39;49;00m cd(tests_dir):[90m[39;49;00m
            tester = EmborgTester(args, expected, expected_type, cmp_dirs, remove)[90m[39;49;00m
            passes = tester.run()[90m[39;49;00m
            [94mif[39;49;00m [95mnot[39;49;00m passes:[90m[39;49;00m
                result = tester.get_result()[90m[39;49;00m
                expected = tester.get_expected()[90m[39;49;00m
>               [94massert[39;49;00m result == expected, [33mf[39;49;00m[33m"[39;49;00m[33mTest ‘[39;49;00m[33m{[39;49;00mname[33m}[39;49;00m[33m’ fails.[39;49;00m[33m"[39;49;00m[90m[39;49;00m
[1m[31mE               AssertionError: Test ‘bathmat’ fails.[0m
[1m[31mE               assert {'exit_status... 'output': ''} == {'exit_status... 'output': ''}[0m
[1m[31mE                 [0m
[1m[31mE                 Omitting 1 identical items, use -vv to show[0m
[1m[31mE                 Differing items:[0m
[1m[31mE                 [0m{[33m'[39;49;00m[33mexit_status[39;49;00m[33m'[39;49;00m: [94m1[39;49;00m}[90m[39;49;00m != [0m{[33m'[39;49;00m[33mexit_status[39;49;00m[33m'[39;49;00m: [94m0[39;49;00m}[90m[39;49;00m[0m
[1m[31mE                 Use -v to get more diff[0m

[1m[31mtests/test_emborg.py[0m:259: AssertionError
[31m[1m_________________________ test_emborg_with_configs[94] _________________________[0m

initialize_configs = Info(
    borg_version=(1, 4, 5),
    fuse_is_missing=True,
)
name = 'allot'
args = '--quiet --config test8 extract -f /⟪EMBORG⟫/tests/configs.symlink/subdir/file'
expected = {'exit_status': 0, 'output': ''}, expected_type = ''
cmp_dirs = 'STARTING_CONFIGS/subdir ./⟪EMBORG⟫/tests/configs/subdir'
remove = 'configs/subdir/file', dependencies = ''

    [0m[37m@parametrize[39;49;00m([90m[39;49;00m
        path = [33mf[39;49;00m[33m'[39;49;00m[33m{[39;49;00mtests_dir[33m}[39;49;00m[33m/test-cases.nt[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
        key = [33m'[39;49;00m[33memborg with configs[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
        schema = emborg_schema[90m[39;49;00m
    )[90m[39;49;00m
    [94mdef[39;49;00m[90m [39;49;00m[92mtest_emborg_with_configs[39;49;00m([90m[39;49;00m
        initialize_configs,[90m[39;49;00m
        name, args, expected, expected_type, cmp_dirs, remove, dependencies[90m[39;49;00m
    ):[90m[39;49;00m
        skip_test_if_missing_dependencies(initialize_configs, dependencies)[90m[39;49;00m
        [94mwith[39;49;00m cd(tests_dir):[90m[39;49;00m
            tester = EmborgTester(args, expected, expected_type, cmp_dirs, remove)[90m[39;49;00m
            passes = tester.run()[90m[39;49;00m
            [94mif[39;49;00m [95mnot[39;49;00m passes:[90m[39;49;00m
                result = tester.get_result()[90m[39;49;00m
                expected = tester.get_expected()[90m[39;49;00m
>               [94massert[39;49;00m result == expected, [33mf[39;49;00m[33m"[39;49;00m[33mTest ‘[39;49;00m[33m{[39;49;00mname[33m}[39;49;00m[33m’ fails.[39;49;00m[33m"[39;49;00m[90m[39;49;00m
[1m[31mE               AssertionError: Test ‘allot’ fails.[0m
[1m[31mE               assert {'exit_status... 'output': ''} == {'exit_status... 'output': ''}[0m
[1m[31mE                 [0m
[1m[31mE                 Omitting 1 identical items, use -vv to show[0m
[1m[31mE                 Differing items:[0m
[1m[31mE                 [0m{[33m'[39;49;00m[33mexit_status[39;49;00m[33m'[39;49;00m: [94m1[39;49;00m}[90m[39;49;00m != [0m{[33m'[39;49;00m[33mexit_status[39;49;00m[33m'[39;49;00m: [94m0[39;49;00m}[90m[39;49;00m[0m
[1m[31mE                 Use -v to get more diff[0m

[1m[31mtests/test_emborg.py[0m:259: AssertionError
[31m[1m_________________________ test_emborg_with_configs[95] _________________________[0m

initialize_configs = Info(
    borg_version=(1, 4, 5),
    fuse_is_missing=True,
)
name = 'clutter', args = '--quiet --config test8 restore configs/subdir'
expected = {'exit_status': 0, 'output': ''}, expected_type = ''
cmp_dirs = 'STARTING_CONFIGS/subdir configs/subdir', remove = 'configs/subdir'
dependencies = ''

    [0m[37m@parametrize[39;49;00m([90m[39;49;00m
        path = [33mf[39;49;00m[33m'[39;49;00m[33m{[39;49;00mtests_dir[33m}[39;49;00m[33m/test-cases.nt[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
        key = [33m'[39;49;00m[33memborg with configs[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
        schema = emborg_schema[90m[39;49;00m
    )[90m[39;49;00m
    [94mdef[39;49;00m[90m [39;49;00m[92mtest_emborg_with_configs[39;49;00m([90m[39;49;00m
        initialize_configs,[90m[39;49;00m
        name, args, expected, expected_type, cmp_dirs, remove, dependencies[90m[39;49;00m
    ):[90m[39;49;00m
        skip_test_if_missing_dependencies(initialize_configs, dependencies)[90m[39;49;00m
        [94mwith[39;49;00m cd(tests_dir):[90m[39;49;00m
            tester = EmborgTester(args, expected, expected_type, cmp_dirs, remove)[90m[39;49;00m
            passes = tester.run()[90m[39;49;00m
            [94mif[39;49;00m [95mnot[39;49;00m passes:[90m[39;49;00m
                result = tester.get_result()[90m[39;49;00m
                expected = tester.get_expected()[90m[39;49;00m
>               [94massert[39;49;00m result == expected, [33mf[39;49;00m[33m"[39;49;00m[33mTest ‘[39;49;00m[33m{[39;49;00mname[33m}[39;49;00m[33m’ fails.[39;49;00m[33m"[39;49;00m[90m[39;49;00m
[1m[31mE               AssertionError: Test ‘clutter’ fails.[0m
[1m[31mE               assert {'exit_status...or directory'} == {'exit_status... 'output': ''}[0m
[1m[31mE                 [0m
[1m[31mE                 Differing items:[0m
[1m[31mE                 [0m{[33m'[39;49;00m[33mexit_status[39;49;00m[33m'[39;49;00m: [94m1[39;49;00m}[90m[39;49;00m != [0m{[33m'[39;49;00m[33mexit_status[39;49;00m[33m'[39;49;00m: [94m0[39;49;00m}[90m[39;49;00m[0m
[1m[31mE                 [0m{[33m'[39;49;00m[33moutput[39;49;00m[33m'[39;49;00m: [33m'[39;49;00m[33mdiff: configs/subdir: No such file or directory[39;49;00m[33m'[39;49;00m}[90m[39;49;00m != [0m{[33m'[39;49;00m[33moutput[39;49;00m[33m'[39;49;00m: [33m'[39;49;00m[33m'[39;49;00m}[90m[39;49;00m[0m
[1m[31mE                 Use -v to get more diff[0m

[1m[31mtests/test_emborg.py[0m:259: AssertionError
[31m[1m_________________________ test_emborg_with_configs[96] _________________________[0m

initialize_configs = Info(
    borg_version=(1, 4, 5),
    fuse_is_missing=True,
)
name = 'interior', args = '--quiet --config test8 restore configs/subdir/file'
expected = {'exit_status': 0, 'output': ''}, expected_type = ''
cmp_dirs = 'STARTING_CONFIGS/subdir configs/subdir'
remove = 'configs/subdir/file', dependencies = ''

    [0m[37m@parametrize[39;49;00m([90m[39;49;00m
        path = [33mf[39;49;00m[33m'[39;49;00m[33m{[39;49;00mtests_dir[33m}[39;49;00m[33m/test-cases.nt[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
        key = [33m'[39;49;00m[33memborg with configs[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
        schema = emborg_schema[90m[39;49;00m
    )[90m[39;49;00m
    [94mdef[39;49;00m[90m [39;49;00m[92mtest_emborg_with_configs[39;49;00m([90m[39;49;00m
        initialize_configs,[90m[39;49;00m
        name, args, expected, expected_type, cmp_dirs, remove, dependencies[90m[39;49;00m
    ):[90m[39;49;00m
        skip_test_if_missing_dependencies(initialize_configs, dependencies)[90m[39;49;00m
        [94mwith[39;49;00m cd(tests_dir):[90m[39;49;00m
            tester = EmborgTester(args, expected, expected_type, cmp_dirs, remove)[90m[39;49;00m
            passes = tester.run()[90m[39;49;00m
            [94mif[39;49;00m [95mnot[39;49;00m passes:[90m[39;49;00m
                result = tester.get_result()[90m[39;49;00m
                expected = tester.get_expected()[90m[39;49;00m
>               [94massert[39;49;00m result == expected, [33mf[39;49;00m[33m"[39;49;00m[33mTest ‘[39;49;00m[33m{[39;49;00mname[33m}[39;49;00m[33m’ fails.[39;49;00m[33m"[39;49;00m[90m[39;49;00m
[1m[31mE               AssertionError: Test ‘interior’ fails.[0m
[1m[31mE               assert {'exit_status...or directory'} == {'exit_status... 'output': ''}[0m
[1m[31mE                 [0m
[1m[31mE                 Differing items:[0m
[1m[31mE                 [0m{[33m'[39;49;00m[33mexit_status[39;49;00m[33m'[39;49;00m: [94m1[39;49;00m}[90m[39;49;00m != [0m{[33m'[39;49;00m[33mexit_status[39;49;00m[33m'[39;49;00m: [94m0[39;49;00m}[90m[39;49;00m[0m
[1m[31mE                 [0m{[33m'[39;49;00m[33moutput[39;49;00m[33m'[39;49;00m: [33m'[39;49;00m[33mdiff: configs/subdir: No such file or directory[39;49;00m[33m'[39;49;00m}[90m[39;49;00m != [0m{[33m'[39;49;00m[33moutput[39;49;00m[33m'[39;49;00m: [33m'[39;49;00m[33m'[39;49;00m}[90m[39;49;00m[0m
[1m[31mE                 Use -v to get more diff[0m

[1m[31mtests/test_emborg.py[0m:259: AssertionError
[31m[1m_______________________________ test_emborg_api ________________________________[0m

initialize = Info(
    borg_version=(1, 4, 5),
    fuse_is_missing=True,
)

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_emborg_api[39;49;00m(initialize):[90m[39;49;00m
        [94mfrom[39;49;00m[90m [39;49;00m[04m[96memborg[39;49;00m[90m [39;49;00m[94mimport[39;49;00m Emborg[90m[39;49;00m
    [90m[39;49;00m
        [90m# get available configs[39;49;00m[90m[39;49;00m
        [90m# do this before changing the working directory so as to test the ability[39;49;00m[90m[39;49;00m
        [90m# to explicitly set the config_dir[39;49;00m[90m[39;49;00m
        config_dir = tests_dir / [33m'[39;49;00m[33m.config/emborg[39;49;00m[33m'[39;49;00m[90m[39;49;00m
        [94mtry[39;49;00m:[90m[39;49;00m
            [94mwith[39;49;00m Emborg([33m'[39;49;00m[33mtests[39;49;00m[33m'[39;49;00m, config_dir=config_dir) [94mas[39;49;00m emborg:[90m[39;49;00m
                configs = emborg.configs[90m[39;49;00m
        [94mexcept[39;49;00m Error [94mas[39;49;00m e:[90m[39;49;00m
            e.report()[90m[39;49;00m
            [94massert[39;49;00m [95mnot[39;49;00m e, [96mstr[39;49;00m(e)[90m[39;49;00m
        [94massert[39;49;00m configs == [33m'[39;49;00m[33mtest0 test1 test2 test3[39;49;00m[33m'[39;49;00m.split()[90m[39;49;00m
    [90m[39;49;00m
        [94mwith[39;49;00m cd(tests_dir):[90m[39;49;00m
    [90m[39;49;00m
            [90m# list each config and assure than it contains expected paths[39;49;00m[90m[39;49;00m
            [94mfor[39;49;00m config [95min[39;49;00m configs:[90m[39;49;00m
                [94mtry[39;49;00m:[90m[39;49;00m
                    [90m# get the name of latest archive[39;49;00m[90m[39;49;00m
                    [94mwith[39;49;00m Emborg(config) [94mas[39;49;00m emborg:[90m[39;49;00m
                        borg = emborg.run_borg([90m[39;49;00m
                            cmd = [33m'[39;49;00m[33mlist[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            args = [[33m'[39;49;00m[33m--json[39;49;00m[33m'[39;49;00m, emborg.destination()][90m[39;49;00m
                        )[90m[39;49;00m
                        response = json.loads(borg.stdout)[90m[39;49;00m
                        archive = response[[33m'[39;49;00m[33marchives[39;49;00m[33m'[39;49;00m][-[94m1[39;49;00m][[33m'[39;49;00m[33marchive[39;49;00m[33m'[39;49;00m][90m[39;49;00m
    [90m[39;49;00m
                        [90m# list files in latest archive[39;49;00m[90m[39;49;00m
                        borg = emborg.run_borg([90m[39;49;00m
                            cmd = [33m'[39;49;00m[33mlist[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            args = [[33m'[39;49;00m[33m--json-lines[39;49;00m[33m'[39;49;00m, emborg.destination(archive)][90m[39;49;00m
                        )[90m[39;49;00m
                        json_data = [33m'[39;49;00m[33m[[39;49;00m[33m'[39;49;00m + [33m'[39;49;00m[33m,[39;49;00m[33m'[39;49;00m.join(borg.stdout.splitlines()) + [33m'[39;49;00m[33m][39;49;00m[33m'[39;49;00m[90m[39;49;00m
                        response = json.loads(json_data)[90m[39;49;00m
                        paths = [96msorted[39;49;00m([entry[[33m'[39;49;00m[33mpath[39;49;00m[33m'[39;49;00m] [94mfor[39;49;00m entry [95min[39;49;00m response])[90m[39;49;00m
                        [94mfor[39;49;00m each [95min[39;49;00m [[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/README[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/overdue.conf[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/settings[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/subdir[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/subdir/file[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/test0[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/test1[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/test2[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/test2excludes[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/test2passphrase[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/test3[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/test4[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/test5[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/test6[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/test6patterns[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/test7[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/test7patterns[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                            [33m'[39;49;00m[33m⟪EMBORG⟫/tests/configs/test8[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                        ]:[90m[39;49;00m
                            each = each.replace([33m"[39;49;00m[33m⟪EMBORG⟫[39;49;00m[33m"[39;49;00m, emborg_dir_wo_slash)[90m[39;49;00m
>                           [94massert[39;49;00m each [95min[39;49;00m paths[90m[39;49;00m
[1m[31mE                           AssertionError: assert 'build/source/tests/configs/subdir' in ['build/source/tests/configs', 'build/source/tests/configs/README', 'build/source/tests/configs/overdue.conf', 'build/source/tests/configs/settings', 'build/source/tests/configs/test0', 'build/source/tests/configs/test1', ...][0m

[1m[31mtests/test_emborg.py[0m:348: AssertionError
----------------------------- Captured stdout call -----------------------------
run_before_borg on test0
run_after_borg on test0
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m tests/test_emborg.py::[1mtest_emborg_with_configs[93][0m - AssertionError: Test ‘bathmat’ fails.
[31mFAILED[0m tests/test_emborg.py::[1mtest_emborg_with_configs[94][0m - AssertionError: Test ‘allot’ fails.
[31mFAILED[0m tests/test_emborg.py::[1mtest_emborg_with_configs[95][0m - AssertionError: Test ‘clutter’ fails.
[31mFAILED[0m tests/test_emborg.py::[1mtest_emborg_with_configs[96][0m - AssertionError: Test ‘interior’ fails.
[31mFAILED[0m tests/test_emborg.py::[1mtest_emborg_api[0m - AssertionError: assert 'build/source/tests/configs/subdir' in ['build/sourc...
[31m============= [31m[1m5 failed[0m, [32m86 passed[0m, [33m21 skipped[0m[31m in 147.78s (0:02:27)[0m[31m =============[0m
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.11 (Zokor), 26.11.20260911.eaad089`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/jr0crp0if9q7yxisyzx7nzx53ay7p2bz-source`

### Notify maintainers

@jpetrucciani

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563026
