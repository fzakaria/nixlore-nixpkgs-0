From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tests.testers.runCommand.bork
Date: Wed, 09 Sep 2026 12:38:06 +0000
Message-ID: <561593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561593
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A tests.testers.runCommand.bork

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/unstable/tests.testers.runCommand.bork.x86_64-linux

### Relevant log output
```console
============================= test session starts ==============================
platform linux -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0 -- /nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14
cachedir: .pytest_cache
rootdir: /build/bork
configfile: pytest.ini
collected 33 items / 17 deselected / 16 selected                               

bork/tests/test_builder.py::test_builder_cwd[ppb-mutant] PASSED          [  6%]
bork/tests/test_builder.py::test_builder_order[ppb-mutant] PASSED        [ 12%]
bork/tests/test_config.py::test_config_compat[ppb-mutant] PASSED         [ 18%]
bork/tests/test_repos.py::test_repo[ppb-mutant] PASSED                   [ 25%]
bork/tests/test_builder.py::test_builder_cwd[emanate] PASSED             [ 31%]
bork/tests/test_builder.py::test_builder_order[emanate] PASSED           [ 37%]
bork/tests/test_config.py::test_config_compat[emanate] PASSED            [ 43%]
bork/tests/test_repos.py::test_repo[emanate] PASSED                      [ 50%]
bork/tests/test_builder.py::test_builder_cwd[homf] FAILED                [ 56%]
bork/tests/test_builder.py::test_builder_order[homf] FAILED              [ 62%]
bork/tests/test_config.py::test_config_compat[homf] PASSED               [ 68%]
bork/tests/test_repos.py::test_repo[homf] FAILED                         [ 75%]
bork/tests/test_builder.py::test_builder_cwd[ppb-vector] PASSED          [ 81%]
bork/tests/test_builder.py::test_builder_order[ppb-vector] PASSED        [ 87%]
bork/tests/test_config.py::test_config_compat[ppb-vector] PASSED         [ 93%]
bork/tests/test_repos.py::test_repo[ppb-vector] PASSED                   [100%]

=================================== FAILURES ===================================
____________________________ test_builder_cwd[homf] ____________________________

project_src = PosixPath('/build/pytest-of-nixbld/pytest-0/homf0')
tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_builder_cwd_homf_0')

    def test_builder_cwd(project_src, tmp_path):
        "Ensure that `builder` does not depend on the current working directory"
        log = logging.getLogger(__name__ + ".test_builder_cwd")
        dst = (tmp_path / 'dist').resolve()
        artefact = partial(_artefact, dst)
    
        with chdir(tmp_path):
          log.info(f"Preparing builder from {Path.cwd()}")
          with builder.prepare(project_src, dst.relative_to(Path.cwd())) as b:
              with chdir(tmp_path / "metadata", mkdir = True):
                  log.info(f"Building metadata from {Path.cwd()}")
>                 metadata(b)

bork/tests/test_builder.py:48: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
bork/tests/test_builder.py:30: in metadata
    meta = b.metadata()
           ^^^^^^^^^^^^
/nix/store/9jpf86f0l9vp11s0am7psf005hma5xj8-python3.14-bork-11.0.0/lib/python3.14/site-packages/bork/builder.py:112: in metadata
    self.metadata_path()
/nix/store/9jpf86f0l9vp11s0am7psf005hma5xj8-python3.14-bork-11.0.0/lib/python3.14/site-packages/bork/builder.py:108: in metadata_path
    return Path(self.bld.metadata_path(out_dir))
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/drlx58a28y5ns5xbl9ak3kd2la0yh6c3-python3.14-build-1.5.1/lib/python3.14/site-packages/build/_builder.py:371: in metadata_path
    metadata = self.prepare('wheel', output_directory)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/drlx58a28y5ns5xbl9ak3kd2la0yh6c3-python3.14-build-1.5.1/lib/python3.14/site-packages/build/_builder.py:327: in prepare
    return self._call_backend(
/nix/store/drlx58a28y5ns5xbl9ak3kd2la0yh6c3-python3.14-build-1.5.1/lib/python3.14/site-packages/build/_builder.py:415: in _call_backend
    with self._handle_backend(hook_name):
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/contextlib.py:162: in __exit__
    self.gen.throw(value)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <build._builder.ProjectBuilder object at 0x7ffff496e650>
hook = 'prepare_metadata_for_build_wheel'

    @contextlib.contextmanager
    def _handle_backend(self, hook: str) -> Iterator[None]:
        try:
            yield
        except pyproject_hooks.BackendUnavailable as exception:
            raise BuildBackendException(
                exception,
                f"Backend '{self._backend}' is not available.",
                sys.exc_info(),
            ) from None
        except subprocess.CalledProcessError as exception:
>           raise BuildBackendException(exception, f'Backend subprocess exited when trying to invoke {hook}') from None
E           build._exceptions.BuildBackendException: Backend subprocess exited when trying to invoke prepare_metadata_for_build_wheel

/nix/store/drlx58a28y5ns5xbl9ak3kd2la0yh6c3-python3.14-build-1.5.1/lib/python3.14/site-packages/build/_builder.py:431: BuildBackendException
----------------------------- Captured stderr call -----------------------------
test_builder.test_builder_cwd INFO Preparing builder from /build/pytest-of-nixbld/pytest-0/test_builder_cwd_homf_0
build INFO Creating isolated environment: venv+pip...
build INFO Installing packages in isolated environment:
- hatchling
test_builder.test_builder_cwd INFO Building metadata from /build/pytest-of-nixbld/pytest-0/test_builder_cwd_homf_0/metadata
bork.builder.metadata_path INFO Building wheel metadata
build INFO Getting metadata for wheel...
Traceback (most recent call last):
  File "/nix/store/hgn9k6lxfmg62q6jhk1yvw89pqjzhiwn-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
    main()
    ~~~~^^
  File "/nix/store/hgn9k6lxfmg62q6jhk1yvw89pqjzhiwn-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hgn9k6lxfmg62q6jhk1yvw89pqjzhiwn-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py", line 175, in prepare_metadata_for_build_wheel
    return hook(metadata_directory, config_settings)
  File "/build/build-env-pfgu_d7v/lib/python3.14/site-packages/hatchling/build.py", line 108, in prepare_metadata_for_build_wheel
    from hatchling.builders.wheel import WheelBuilder
  File "/build/build-env-pfgu_d7v/lib/python3.14/site-packages/hatchling/builders/wheel.py", line 17, in <module>
    from hatchling.builders.plugin.interface import BuilderInterface
  File "/build/build-env-pfgu_d7v/lib/python3.14/site-packages/hatchling/builders/plugin/interface.py", line 11, in <module>
    from hatchling.plugin.manager import PluginManagerBound
  File "/build/build-env-pfgu_d7v/lib/python3.14/site-packages/hatchling/plugin/__init__.py", line 1, in <module>
    import pluggy
ModuleNotFoundError: No module named 'pluggy'
------------------------------ Captured log call -------------------------------
INFO     test_builder.test_builder_cwd:test_builder.py:44 Preparing builder from /build/pytest-of-nixbld/pytest-0/test_builder_cwd_homf_0
INFO     build:env.py:151 Creating isolated environment: venv+pip...
INFO     build:env.py:224 Installing packages in isolated environment:
- hatchling
INFO     test_builder.test_builder_cwd:test_builder.py:47 Building metadata from /build/pytest-of-nixbld/pytest-0/test_builder_cwd_homf_0/metadata
INFO     bork.builder.metadata_path:builder.py:104 Building wheel metadata
INFO     build:_builder.py:325 Getting metadata for wheel...
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.2, NixOS, 26.11 (Zokor), 26.11.20260831.5fa2004`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/5vgwp4bafaj5gvzfmds846lvgj0slmg9-source`

### Notify maintainers

@nicoonoclaste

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
GitHub: https://github.com/NixOS/nixpkgs/issues/561593
