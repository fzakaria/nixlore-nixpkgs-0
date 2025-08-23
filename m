From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.pkgs.rencode
Date: Sat, 23 Aug 2025 09:40:12 +0000
Message-ID: <436139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436139
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix build nixpkgs/master#python3.pkgs.rencode

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/5hkqdfl81mflk7qj6wl7b03brjfy8k3a-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/timetest.py"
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
[1m* Building wheel...[0m
[1/1] Cythonizing rencode/_rencode.pyx
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[01m[Kgcc:[m[K [01;31m[Kerror: [m[Kunrecognized command-line option ‘[01m[K-msse[m[K’
[01m[Kgcc:[m[K [01;31m[Kerror: [m[Kunrecognized command-line option ‘[01m[K-msse2[m[K’
[01m[Kgcc:[m[K [01;31m[Kerror: [m[Kunrecognized command-line option ‘[01m[K-mfma[m[K’
[01m[Kgcc:[m[K [01;31m[Kerror: [m[Kunrecognized command-line option ‘[01m[K-mfpmath=sse[m[K’
Traceback (most recent call last):
  File [35m"/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/spawn.py"[0m, line [35m87[0m, in [35mspawn[0m
    [31msubprocess.check_call[0m[1;31m(cmd, env=_inject_macos_ver(env))[0m
    [31m~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/subprocess.py"[0m, line [35m419[0m, in [35mcheck_call[0m
    raise CalledProcessError(retcode, cmd)
[1;35msubprocess.CalledProcessError[0m: [35mCommand '['/nix/store/sf05r8srgh21m1804jvagbidggh05n08-gcc-wrapper-14.3.0/bin/gcc', '-fno-strict-overflow', '-Wsign-compare', '-DNDEBUG', '-g', '-O3', '-Wall', '-I/nix/store/r9w5r3pxfc9x5lp2c3x8zzgkyardvf58-libxcrypt-4.4.38/include', '-fPIC', '-I/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/include/python3.13', '-c', 'rencode/_rencode.c', '-o', 'build/temp.linux-aarch64-cpython-313/rencode/_rencode.o', '-march=native', '-O3', '-msse', '-msse2', '-mfma', '-mfpmath=sse']' returned non-zero exit status 1.[0m

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File [35m"/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/compilers/C/unix.py"[0m, line [35m221[0m, in [35m_compile[0m
    [31mself.spawn[0m[1;31m(compiler_so + cc_args + [src, '-o', obj] + extra_postargs)[0m
    [31m~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/compilers/C/base.py"[0m, line [35m1158[0m, in [35mspawn[0m
    [31mspawn[0m[1;31m(cmd, dry_run=self.dry_run, **kwargs)[0m
    [31m~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/spawn.py"[0m, line [35m93[0m, in [35mspawn[0m
    raise DistutilsExecError(
        f"command {_debug(cmd)!r} failed with exit code {err.returncode}"
    ) from err
[1;35mdistutils.errors.DistutilsExecError[0m: [35mcommand '/nix/store/sf05r8srgh21m1804jvagbidggh05n08-gcc-wrapper-14.3.0/bin/gcc' failed with exit code 1[0m

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File [35m"/build/source/build.py"[0m, line [35m59[0m, in [35m<module>[0m
    [31mbuild[0m[1;31m()[0m
    [31m~~~~~[0m[1;31m^^[0m
  File [35m"/build/source/build.py"[0m, line [35m44[0m, in [35mbuild[0m
    [31mcmd.run[0m[1;31m()[0m
    [31m~~~~~~~[0m[1;31m^^[0m
  File [35m"/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/build_ext.py"[0m, line [35m96[0m, in [35mrun[0m
    [31m_build_ext.run[0m[1;31m(self)[0m
    [31m~~~~~~~~~~~~~~[0m[1;31m^^^^^^[0m
  File [35m"/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py"[0m, line [35m368[0m, in [35mrun[0m
    [31mself.build_extensions[0m[1;31m()[0m
    [31m~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^[0m
  File [35m"/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py"[0m, line [35m484[0m, in [35mbuild_extensions[0m
    [31mself._build_extensions_serial[0m[1;31m()[0m
    [31m~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^[0m
  File [35m"/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py"[0m, line [35m510[0m, in [35m_build_extensions_serial[0m
    [31mself.build_extension[0m[1;31m(ext)[0m
    [31m~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^[0m
  File [35m"/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/build_ext.py"[0m, line [35m261[0m, in [35mbuild_extension[0m
    [31m_build_ext.build_extension[0m[1;31m(self, ext)[0m
    [31m~~~~~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^[0m
  File [35m"/nix/store/27jc2ngsh56ci34k67cp8blcqsw3v3nj-python3.13-cython-3.1.2/lib/python3.13/site-packages/Cython/Distutils/build_ext.py"[0m, line [35m136[0m, in [35mbuild_extension[0m
    [31msuper().build_extension[0m[1;31m(ext)[0m
    [31m~~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^[0m
  File [35m"/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py"[0m, line [35m565[0m, in [35mbuild_extension[0m
    objects = self.compiler.compile(
        sources,
    ...<5 lines>...
        depends=ext.depends,
    )
  File [35m"/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/compilers/C/base.py"[0m, line [35m655[0m, in [35mcompile[0m
    [31mself._compile[0m[1;31m(obj, src, ext, cc_args, extra_postargs, pp_opts)[0m
    [31m~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/compilers/C/unix.py"[0m, line [35m223[0m, in [35m_compile[0m
    raise CompileError(msg)
[1;35mdistutils.compilers.C.errors.CompileError[0m: [35mcommand '/nix/store/sf05r8srgh21m1804jvagbidggh05n08-gcc-wrapper-14.3.0/bin/gcc' failed with exit code 1[0m
Traceback (most recent call last):
  File [35m"/nix/store/wr21kdsac86vd75f7d3nazi91m6lx7dw-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py"[0m, line [35m389[0m, in [35m<module>[0m
    [31mmain[0m[1;31m()[0m
    [31m~~~~[0m[1;31m^^[0m
  File [35m"/nix/store/wr21kdsac86vd75f7d3nazi91m6lx7dw-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py"[0m, line [35m373[0m, in [35mmain[0m
    json_out["return_val"] = [31mhook[0m[1;31m(**hook_input["kwargs"])[0m
                             [31m~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/wr21kdsac86vd75f7d3nazi91m6lx7dw-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py"[0m, line [35m280[0m, in [35mbuild_wheel[0m
    return [31m_build_backend().build_wheel[0m[1;31m([0m
           [31m~~~~~~~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^[0m
        [1;31mwheel_directory, config_settings, metadata_directory[0m
        [1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
    [1;31m)[0m
    [1;31m^[0m
  File [35m"/nix/store/830an2m2hrd2rr2jbbh8g6rsgjyf484h-python3.13-poetry-core-2.1.3/lib/python3.13/site-packages/poetry/core/masonry/api.py"[0m, line [35m58[0m, in [35mbuild_wheel[0m
    return [31mWheelBuilder.make_in[0m[1;31m([0m
           [31m~~~~~~~~~~~~~~~~~~~~[0m[1;31m^[0m
        [1;31mpoetry,[0m
        [1;31m^^^^^^^[0m
    ...<2 lines>...
        [1;31mconfig_settings=config_settings,[0m
        [1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
    [1;31m)[0m
    [1;31m^[0m
  File [35m"/nix/store/830an2m2hrd2rr2jbbh8g6rsgjyf484h-python3.13-poetry-core-2.1.3/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py"[0m, line [35m95[0m, in [35mmake_in[0m
    [31mwb.build[0m[1;31m(target_dir=directory)[0m
    [31m~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/830an2m2hrd2rr2jbbh8g6rsgjyf484h-python3.13-poetry-core-2.1.3/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py"[0m, line [35m134[0m, in [35mbuild[0m
    [31mself._build[0m[1;31m(zip_file)[0m
    [31m~~~~~~~~~~~[0m[1;31m^^^^^^^^^^[0m
  File [35m"/nix/store/830an2m2hrd2rr2jbbh8g6rsgjyf484h-python3.13-poetry-core-2.1.3/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py"[0m, line [35m183[0m, in [35m_build[0m
    [31mself._run_build_script[0m[1;31m(self._package.build_script)[0m
    [31m~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/830an2m2hrd2rr2jbbh8g6rsgjyf484h-python3.13-poetry-core-2.1.3/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py"[0m, line [35m304[0m, in [35m_run_build_script[0m
    [31msubprocess.check_call[0m[1;31m([self.executable.as_posix(), build_script])[0m
    [31m~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/subprocess.py"[0m, line [35m419[0m, in [35mcheck_call[0m
    raise CalledProcessError(retcode, cmd)
[1;35msubprocess.CalledProcessError[0m: [35mCommand '['/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/bin/python3.13', 'build.py']' returned non-zero exit status 1.[0m

[91mERROR[0m Backend subprocess exited when trying to invoke build_wheel
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.16.1-asahi, NixOS, 25.11 (Xantusia), 25.11.20250822.501e5f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250822-7553d0a
System type: aarch64-linux
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: [,,,]
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/davac8gjixm295sdx8aqwbz6h30254g8-lix-2.94.0-dev-pre20250822-7553d0a/share`
 - nixpkgs: `/nix/store/vszp9jwc2a9bhrgihd7xkcpzj9pxcxgb-source`

### Notify maintainers

Package has no maintainers

Is failing for me as a dependency of deluge. maintainer: @ebzzry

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
GitHub: https://github.com/NixOS/nixpkgs/issues/436139
