From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-rebuild-ng (darwin, sandbox issue)
Date: Mon, 20 Apr 2026 22:56:21 +0000
Message-ID: <511860.c4284788679@nixpkgs.nixlore.dev>
In-Reply-To: <511860@nixpkgs.nixlore.dev>
References: <511860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511860#issuecomment-4284788679
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. What system are you on?

Because it's the checkPhase that is failing, if I rebuild without the `--rebuild` flag, I get a cached success, but using the same commit as you're using above:
```console
$ git rev-parse HEAD
1a2cead235acd31ea9ac76197d0042d8cea8e47e
$ nix build --rebuild .#nixos-rebuild-ng
error: Cannot build '/nix/store/41h1x5i2ws02rg7b5sdk5l3khswa3zns-nixos-rebuild-ng-26.05.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gkpr0vknrvb3xvqkc1hzjhpfnvzyqzib-nixos-rebuild-ng-26.05
         /nix/store/zxa6fnw7054nvkkj63xin2bmx33f302g-nixos-rebuild-ng-26.05-dist
       Last 25 log lines:
       >
       > tests/test_nix.py:910:
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       > nixos_rebuild/nix.py:746: in upgrade_channels
       >     or (channel_path / ".update-on-nixos-rebuild").exists()
       >        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > /nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/lib/python3.13/pathlib/_abc.py:450: in exists
       >     self.stat(follow_symlinks=follow_symlinks)
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > self = PosixPath('/nix/var/nix/profiles/per-user/root/channels/nixos-hardware/.update-on-nixos-rebuild')
       >
       >     def stat(self, *, follow_symlinks=True):
       >         """
       >         Return the result of the stat() system call on this path, like
       >         os.stat() does.
       >         """
       > >       return os.stat(self, follow_symlinks=follow_symlinks)
       >                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > E       PermissionError: [Errno 1] Operation not permitted: '/nix/var/nix/profiles/per-user/root/channels/nixos-hardware/.update-on-nixos-rebuild'
       >
       > /nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/lib/python3.13/pathlib/_local.py:515: PermissionError
       > =========================== short test summary info ============================
       > FAILED tests/test_nix.py::test_upgrade_channels - PermissionError: [Errno 1] Operation not permitted: '/nix/var/nix/profiles/per-user/root/channels/nixos-hardware/.update-on-nixos-rebuild'
       > ========================= 1 failed, 59 passed in 0.25s =========================
       For full logs, run:
         nix log /nix/store/41h1x5i2ws02rg7b5sdk5l3khswa3zns-nixos-rebuild-ng-26.05.drv
```
Also fails with the old-style command as long as I delete the store path first:
```
this derivation will be built:
  /nix/store/41h1x5i2ws02rg7b5sdk5l3khswa3zns-nixos-rebuild-ng-26.05.drv
building '/nix/store/41h1x5i2ws02rg7b5sdk5l3khswa3zns-nixos-rebuild-ng-26.05.drv'...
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
unpacking source archive /nix/store/1h8sw1pvjwvz4msdaj1l9917bic8amjv-src
source root is src
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "src/tests/test_utils.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating nixos_rebuild.egg-info
writing nixos_rebuild.egg-info/PKG-INFO
writing dependency_links to nixos_rebuild.egg-info/dependency_links.txt
writing entry points to nixos_rebuild.egg-info/entry_points.txt
writing top-level names to nixos_rebuild.egg-info/top_level.txt
writing manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
reading manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
writing manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
* Building wheel...
running bdist_wheel
running build
running build_py
creating build/lib/nixos_rebuild
copying nixos_rebuild/services.py -> build/lib/nixos_rebuild
copying nixos_rebuild/nix.py -> build/lib/nixos_rebuild
copying nixos_rebuild/models.py -> build/lib/nixos_rebuild
copying nixos_rebuild/constants.py -> build/lib/nixos_rebuild
copying nixos_rebuild/tmpdir.py -> build/lib/nixos_rebuild
copying nixos_rebuild/__init__.py -> build/lib/nixos_rebuild
copying nixos_rebuild/utils.py -> build/lib/nixos_rebuild
copying nixos_rebuild/process.py -> build/lib/nixos_rebuild
copying nixos_rebuild/__main__.py -> build/lib/nixos_rebuild
running egg_info
writing nixos_rebuild.egg-info/PKG-INFO
writing dependency_links to nixos_rebuild.egg-info/dependency_links.txt
writing entry points to nixos_rebuild.egg-info/entry_points.txt
writing top-level names to nixos_rebuild.egg-info/top_level.txt
reading manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
writing manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
copying nixos_rebuild/repl.nix.template -> build/lib/nixos_rebuild
installing to build/bdist.macosx-14.0-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-14.0-arm64/wheel
creating build/bdist.macosx-14.0-arm64/wheel/nixos_rebuild
copying build/lib/nixos_rebuild/services.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/nix.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/models.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/constants.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/tmpdir.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/__init__.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/repl.nix.template -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/utils.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/process.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/__main__.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
running install_egg_info
Copying nixos_rebuild.egg-info to build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild-0.0.0-py3.13.egg-info
running install_scripts
creating build/bdist.macosx-14.0-arm64/wheel/nixos_rebuild-0.0.0.dist-info/WHEEL
creating '/nix/var/nix/builds/nix-26499-809231602/src/dist/.tmp-zhnkdwx1/nixos_rebuild-0.0.0-py3-none-any.whl' and adding 'build/bdist.macosx-14.0-arm64/wheel' to it
adding 'nixos_rebuild/__init__.py'
adding 'nixos_rebuild/__main__.py'
adding 'nixos_rebuild/constants.py'
adding 'nixos_rebuild/models.py'
adding 'nixos_rebuild/nix.py'
adding 'nixos_rebuild/process.py'
adding 'nixos_rebuild/repl.nix.template'
adding 'nixos_rebuild/services.py'
adding 'nixos_rebuild/tmpdir.py'
adding 'nixos_rebuild/utils.py'
adding 'nixos_rebuild-0.0.0.dist-info/METADATA'
adding 'nixos_rebuild-0.0.0.dist-info/WHEEL'
adding 'nixos_rebuild-0.0.0.dist-info/entry_points.txt'
adding 'nixos_rebuild-0.0.0.dist-info/top_level.txt'
adding 'nixos_rebuild-0.0.0.dist-info/RECORD'
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built nixos_rebuild-0.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nixos_rebuild-0.0.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed nixos_rebuild-0.0.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-26499-809231602/ in /nix/store/gkpr0vknrvb3xvqkc1hzjhpfnvzyqzib-nixos-rebuild-ng-26.05...
gzipping man pages under /nix/store/gkpr0vknrvb3xvqkc1hzjhpfnvzyqzib-nixos-rebuild-ng-26.05/share/man/
patching script interpreter paths in /nix/store/gkpr0vknrvb3xvqkc1hzjhpfnvzyqzib-nixos-rebuild-ng-26.05
stripping (with command strip and flags -S) in  /nix/store/gkpr0vknrvb3xvqkc1hzjhpfnvzyqzib-nixos-rebuild-ng-26.05/lib /nix/store/gkpr0vknrvb3xvqkc1hzjhpfnvzyqzib-nixos-rebuild-ng-26.05/bin
checking for references to /nix/var/nix/builds/nix-26499-809231602/ in /nix/store/qn4idd9jbf8vky17izqi93lfbdkph7zx-nixos-rebuild-ng-26.05-dist...
patching script interpreter paths in /nix/store/qn4idd9jbf8vky17izqi93lfbdkph7zx-nixos-rebuild-ng-26.05-dist
Rewriting #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/bin/python3.13 to #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12
wrapping `/nix/store/gkpr0vknrvb3xvqkc1hzjhpfnvzyqzib-nixos-rebuild-ng-26.05/bin/nixos-rebuild'...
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
pytest flags: -m pytest -vv
============================= test session starts ==============================
platform darwin -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0 -- /nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/bin/python3.13
cachedir: .pytest_cache
rootdir: /nix/var/nix/builds/nix-26499-809231602/src
configfile: pyproject.toml
collected 60 items                                                             

tests/test_main.py::test_parse_args PASSED                               [  1%]
tests/test_main.py::test_execute_nix_boot PASSED                         [  3%]
tests/test_main.py::test_execute_nix_build PASSED                        [  5%]
tests/test_main.py::test_execute_nix_build_vm PASSED                     [  6%]
tests/test_main.py::test_execute_nix_build_image_flake PASSED            [  8%]
tests/test_main.py::test_execute_nix_switch_flake PASSED                 [ 10%]
tests/test_main.py::test_execute_nix_switch_build_target_host PASSED     [ 11%]
tests/test_main.py::test_execute_nix_switch_flake_target_host PASSED     [ 13%]
tests/test_main.py::test_execute_nix_switch_flake_build_host PASSED      [ 15%]
tests/test_main.py::test_execute_switch_rollback PASSED                  [ 16%]
tests/test_main.py::test_execute_build PASSED                            [ 18%]
tests/test_main.py::test_execute_build_dry_run_build_and_target_remote PASSED [ 20%]
tests/test_main.py::test_execute_test_flake PASSED                       [ 21%]
tests/test_main.py::test_execute_test_rollback PASSED                    [ 23%]
tests/test_main.py::test_execute_switch_store_path PASSED                [ 25%]
tests/test_main.py::test_execute_switch_store_path_target_host PASSED    [ 26%]
tests/test_models.py::test_build_attr_from_arg PASSED                    [ 28%]
tests/test_models.py::test_build_attr_to_attr PASSED                     [ 30%]
tests/test_models.py::test_flake_parse PASSED                            [ 31%]
tests/test_models.py::test_flake_to_attr PASSED                          [ 33%]
tests/test_models.py::test_flake__str__ PASSED                           [ 35%]
tests/test_models.py::test_flake_resolve_path_if_exists PASSED           [ 36%]
tests/test_models.py::test_flake_from_arg PASSED                         [ 38%]
tests/test_models.py::test_profile_from_arg PASSED                       [ 40%]
tests/test_models.py::test_grouped_nix_args_flake_build_flags PASSED     [ 41%]
tests/test_nix.py::test_build PASSED                                     [ 43%]
tests/test_nix.py::test_build_flake PASSED                               [ 45%]
tests/test_nix.py::test_build_remote PASSED                              [ 46%]
tests/test_nix.py::test_build_remote_flake PASSED                        [ 48%]
tests/test_nix.py::test_copy_closure PASSED                              [ 50%]
tests/test_nix.py::test_edit PASSED                                      [ 51%]
tests/test_nix.py::test_edit_flake PASSED                                [ 53%]
tests/test_nix.py::test_get_build_image_variants PASSED                  [ 55%]
tests/test_nix.py::test_get_build_image_variants_flake PASSED            [ 56%]
tests/test_nix.py::test_get_nixpkgs_rev PASSED                           [ 58%]
tests/test_nix.py::test_get_generations PASSED                           [ 60%]
tests/test_nix.py::test_get_generations_with_profile PASSED              [ 61%]
tests/test_nix.py::test_get_generations_from_nix_env PASSED              [ 63%]
tests/test_nix.py::test_list_generations PASSED                          [ 65%]
tests/test_nix.py::test_diff_closures PASSED                             [ 66%]
tests/test_nix.py::test_repl PASSED                                      [ 68%]
tests/test_nix.py::test_repl_flake PASSED                                [ 70%]
tests/test_nix.py::test_rollback PASSED                                  [ 71%]
tests/test_nix.py::test_rollback_temporary_profile PASSED                [ 73%]
tests/test_nix.py::test_set_profile PASSED                               [ 75%]
tests/test_nix.py::test_switch_to_configuration_without_systemd_run PASSED [ 76%]
tests/test_nix.py::test_switch_to_configuration_with_systemd_run PASSED  [ 78%]
tests/test_nix.py::test_upgrade_channels FAILED                          [ 80%]
tests/test_process.py::test_remote_shell_script PASSED                   [ 81%]
tests/test_process.py::test_run_wrapper PASSED                           [ 83%]
tests/test_process.py::test__kill_long_running_ssh_process PASSED        [ 85%]
tests/test_process.py::test_remote_from_name PASSED                      [ 86%]
tests/test_process.py::test_ssh_host PASSED                              [ 88%]
tests/test_process.py::test_custom_sudo_args PASSED                      [ 90%]
tests/test_services.py::test_reexec PASSED                               [ 91%]
tests/test_services.py::test_reexec_flake PASSED                         [ 93%]
tests/test_services.py::test_reexec_skip_if_already_reexec PASSED        [ 95%]
tests/test_utils.py::test_dict_to_flags PASSED                           [ 96%]
tests/test_utils.py::test_remap_dicts PASSED                             [ 98%]
tests/test_utils.py::test_tabulate PASSED                                [100%]

=================================== FAILURES ===================================
____________________________ test_upgrade_channels _____________________________

mock_run = <function run_wrapper at 0x108c20220>
mock_geteuid = <MagicMock name='geteuid' spec='builtin_function_or_method' id='4442233824'>
mock_is_dir = <function is_dir at 0x108c23d80>
mock_glob = <function glob at 0x108c236a0>

    @patch(
        "pathlib.Path.glob",
        autospec=True,
        return_value=[
            Path("/nix/var/nix/profiles/per-user/root/channels/nixos"),
            Path("/nix/var/nix/profiles/per-user/root/channels/nixos-hardware"),
            Path("/nix/var/nix/profiles/per-user/root/channels/home-manager"),
        ],
    )
    @patch("pathlib.Path.is_dir", autospec=True, return_value=True)
    @patch("os.geteuid", autospec=True, return_value=1000)
    @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
    def test_upgrade_channels(
        mock_run: Mock,
        mock_geteuid: Mock,
        mock_is_dir: Mock,
        mock_glob: Mock,
    ) -> None:
        with pytest.raises(m.NixOSRebuildError) as e:
            n.upgrade_channels(all_channels=False, sudo=False)
        assert str(e.value) == (
            "error: if you pass the '--upgrade' or '--upgrade-all' flag, you must "
            "also pass '--sudo' or run the command as root (e.g., with sudo)"
        )
    
>       n.upgrade_channels(all_channels=False, sudo=True)

tests/test_nix.py:910: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
nixos_rebuild/nix.py:746: in upgrade_channels
    or (channel_path / ".update-on-nixos-rebuild").exists()
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/lib/python3.13/pathlib/_abc.py:450: in exists
    self.stat(follow_symlinks=follow_symlinks)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = PosixPath('/nix/var/nix/profiles/per-user/root/channels/nixos-hardware/.update-on-nixos-rebuild')

    def stat(self, *, follow_symlinks=True):
        """
        Return the result of the stat() system call on this path, like
        os.stat() does.
        """
>       return os.stat(self, follow_symlinks=follow_symlinks)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       PermissionError: [Errno 1] Operation not permitted: '/nix/var/nix/profiles/per-user/root/channels/nixos-hardware/.update-on-nixos-rebuild'

/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/lib/python3.13/pathlib/_local.py:515: PermissionError
=========================== short test summary info ============================
FAILED tests/test_nix.py::test_upgrade_channels - PermissionError: [Errno 1] Operation not permitted: '/nix/var/nix/profiles/per-user/root/channels/nixos-hardware/.update-on-nixos-rebuild'
========================= 1 failed, 59 passed in 0.22s =========================
error: Cannot build '/nix/store/41h1x5i2ws02rg7b5sdk5l3khswa3zns-nixos-rebuild-ng-26.05.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gkpr0vknrvb3xvqkc1hzjhpfnvzyqzib-nixos-rebuild-ng-26.05
         /nix/store/zxa6fnw7054nvkkj63xin2bmx33f302g-nixos-rebuild-ng-26.05-dist
       Last 25 log lines:
       >
       > tests/test_nix.py:910:
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       > nixos_rebuild/nix.py:746: in upgrade_channels
       >     or (channel_path / ".update-on-nixos-rebuild").exists()
       >        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > /nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/lib/python3.13/pathlib/_abc.py:450: in exists
       >     self.stat(follow_symlinks=follow_symlinks)
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > self = PosixPath('/nix/var/nix/profiles/per-user/root/channels/nixos-hardware/.update-on-nixos-rebuild')
       >
       >     def stat(self, *, follow_symlinks=True):
       >         """
       >         Return the result of the stat() system call on this path, like
       >         os.stat() does.
       >         """
       > >       return os.stat(self, follow_symlinks=follow_symlinks)
       >                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > E       PermissionError: [Errno 1] Operation not permitted: '/nix/var/nix/profiles/per-user/root/channels/nixos-hardware/.update-on-nixos-rebuild'
       >
       > /nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/lib/python3.13/pathlib/_local.py:515: PermissionError
       > =========================== short test summary info ============================
       > FAILED tests/test_nix.py::test_upgrade_channels - PermissionError: [Errno 1] Operation not permitted: '/nix/var/nix/profiles/per-user/root/channels/nixos-hardware/.update-on-nixos-rebuild'
       > ========================= 1 failed, 59 passed in 0.22s =========================
       For full logs, run:
         nix log /nix/store/41h1x5i2ws02rg7b5sdk5l3khswa3zns-nixos-rebuild-ng-26.05.drv
```
