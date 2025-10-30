From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.redbaron
Date: Thu, 30 Oct 2025 03:54:22 +0000
Message-ID: <456892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456892
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-build -A python3Packages.redbaron

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310473938

### Relevant log output
```console
nix-build -A python3Packages.redbaron
this derivation will be built:
  /nix/store/qn1fp28zpjbpmfppibnn0mmjhkj9samm-python3.13-redbaron-0.9.2.drv
these 5 paths will be fetched (0.80 MiB download, 1.54 MiB unpacked):
  /nix/store/vkiyc4rcxnxjddf6zavp2wfqsgmz4nri-python3.13-appdirs-1.4.4
  /nix/store/15qccd64g71p9z57ihabva1ndbc8yabx-python3.13-baron-0.10.1
  /nix/store/ba61i89p6jc8ra9kaiaxwh8kj7pwdx9d-python3.13-rply-0.7.8
  /nix/store/jvnjw715rxqlqaw39zbkddxcmwkg60yv-redbaron-0.9.2.tar.gz
  /nix/store/15mgivjw9r1gda1mg2rijq8x95ip8y7n-setuptools-build-hook
copying path '/nix/store/jvnjw715rxqlqaw39zbkddxcmwkg60yv-redbaron-0.9.2.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/15mgivjw9r1gda1mg2rijq8x95ip8y7n-setuptools-build-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/vkiyc4rcxnxjddf6zavp2wfqsgmz4nri-python3.13-appdirs-1.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/ba61i89p6jc8ra9kaiaxwh8kj7pwdx9d-python3.13-rply-0.7.8' from 'https://cache.nixos.org'...
copying path '/nix/store/15qccd64g71p9z57ihabva1ndbc8yabx-python3.13-baron-0.10.1' from 'https://cache.nixos.org'...
building '/nix/store/qn1fp28zpjbpmfppibnn0mmjhkj9samm-python3.13-redbaron-0.9.2.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/jvnjw715rxqlqaw39zbkddxcmwkg60yv-redbaron-0.9.2.tar.gz
source root is redbaron-0.9.2
setting SOURCE_DATE_EPOCH to timestamp 1552849137 of file "redbaron-0.9.2/setup.cfg"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
setup.py build flags: ''
warning: pypandoc module not found, could not convert Markdown to RST
/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU Lesser General Public License v3 (LGPLv3)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
The [wheel] section is deprecated. Use [bdist_wheel] instead.
/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:135: SetuptoolsDeprecationWarning: bdist_wheel.universal is deprecated
!!

        ********************************************************************************
        With Python 2.7 end-of-life, support for building universal wheels
        (i.e., wheels that support both Python 2 and Python 3)
        is being obviated.
        Please discontinue using this option, or if you still need it,
        file an issue with pypa/setuptools describing your use case.

        This deprecation is overdue, please update your project and remove deprecated
        calls to avoid build errors in the future.
        ********************************************************************************

!!
  self.finalize_options()
running build
running build_py
creating build/lib/redbaron
copying redbaron/nodes.py -> build/lib/redbaron
copying redbaron/utils.py -> build/lib/redbaron
copying redbaron/redbaron.py -> build/lib/redbaron
copying redbaron/private_config.py -> build/lib/redbaron
copying redbaron/__init__.py -> build/lib/redbaron
copying redbaron/base_nodes.py -> build/lib/redbaron
copying redbaron/syntax_highlight.py -> build/lib/redbaron
/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:90: SetuptoolsDeprecationWarning: setup.py install is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` directly.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        By 2025-Oct-31, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
        ********************************************************************************

!!
  self.initialize_options()
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/redbaron
copying build/lib/redbaron/nodes.py -> build/bdist.linux-x86_64/wheel/./redbaron
copying build/lib/redbaron/utils.py -> build/bdist.linux-x86_64/wheel/./redbaron
copying build/lib/redbaron/redbaron.py -> build/bdist.linux-x86_64/wheel/./redbaron
copying build/lib/redbaron/private_config.py -> build/bdist.linux-x86_64/wheel/./redbaron
copying build/lib/redbaron/__init__.py -> build/bdist.linux-x86_64/wheel/./redbaron
copying build/lib/redbaron/base_nodes.py -> build/bdist.linux-x86_64/wheel/./redbaron
copying build/lib/redbaron/syntax_highlight.py -> build/bdist.linux-x86_64/wheel/./redbaron
running install_egg_info
running egg_info
writing redbaron.egg-info/PKG-INFO
writing dependency_links to redbaron.egg-info/dependency_links.txt
writing requirements to redbaron.egg-info/requires.txt
writing top-level names to redbaron.egg-info/top_level.txt
reading manifest file 'redbaron.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'redbaron.egg-info/SOURCES.txt'
Copying redbaron.egg-info to build/bdist.linux-x86_64/wheel/./redbaron-0.9.2-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/redbaron-0.9.2.dist-info/WHEEL
creating 'dist/redbaron-0.9.2-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'redbaron/__init__.py'
adding 'redbaron/base_nodes.py'
adding 'redbaron/nodes.py'
adding 'redbaron/private_config.py'
adding 'redbaron/redbaron.py'
adding 'redbaron/syntax_highlight.py'
adding 'redbaron/utils.py'
adding 'redbaron-0.9.2.dist-info/METADATA'
adding 'redbaron-0.9.2.dist-info/WHEEL'
adding 'redbaron-0.9.2.dist-info/top_level.txt'
adding 'redbaron-0.9.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: installPhase
Executing pypaInstallPhase
/nix/store/jx9vj0nsi3z4nhdgwhcmdjdk4lwijc6j-python3.13-redbaron-0.9.2/lib/python3.13/site-packages/redbaron/base_nodes.py:1256: SyntaxWarning: invalid escape sequence '\s'
  if re.match("^\s*%s" % indented_type, string):
/nix/store/jx9vj0nsi3z4nhdgwhcmdjdk4lwijc6j-python3.13-redbaron-0.9.2/lib/python3.13/site-packages/redbaron/base_nodes.py:690: SyntaxWarning: "is" with 'str' literal. Did you mean "=="?
  if self.on_attribute is "root":
/nix/store/jx9vj0nsi3z4nhdgwhcmdjdk4lwijc6j-python3.13-redbaron-0.9.2/lib/python3.13/site-packages/redbaron/base_nodes.py:1256: SyntaxWarning: invalid escape sequence '\s'
  if re.match("^\s*%s" % indented_type, string):
Successfully installed redbaron-0.9.2-py2.py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/jx9vj0nsi3z4nhdgwhcmdjdk4lwijc6j-python3.13-redbaron-0.9.2
checking for references to /build/ in /nix/store/jx9vj0nsi3z4nhdgwhcmdjdk4lwijc6j-python3.13-redbaron-0.9.2...
patching script interpreter paths in /nix/store/jx9vj0nsi3z4nhdgwhcmdjdk4lwijc6j-python3.13-redbaron-0.9.2
stripping (with command strip and flags -S -p) in  /nix/store/jx9vj0nsi3z4nhdgwhcmdjdk4lwijc6j-python3.13-redbaron-0.9.2/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/6f973r86g60f9a7ws0nx6r87wxajbj1g-python3.13-redbaron-0.9.2-dist
checking for references to /build/ in /nix/store/6f973r86g60f9a7ws0nx6r87wxajbj1g-python3.13-redbaron-0.9.2-dist...
patching script interpreter paths in /nix/store/6f973r86g60f9a7ws0nx6r87wxajbj1g-python3.13-redbaron-0.9.2-dist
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
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.8, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/redbaron-0.9.2
collected 1431 items

tests/test_at.py .                                                       [  0%]
tests/test_helpers.py ..............................                     [  2%]
tests/test_indentation.py ....                                           [  2%]
tests/test_initial_parsing.py .......................................... [  5%]
........................................................................ [ 10%]
...................................                                      [ 12%]
tests/test_insert.py .............................                       [ 14%]
tests/test_no_pygments.py ........F                                      [ 15%]
tests/test_path.py ............................                          [ 17%]
tests/test_position.py ............................                      [ 19%]
tests/test_proxy_list.py ............................................... [ 22%]
........................................................................ [ 27%]
...........................................................              [ 31%]
tests/test_redbaron.py .....                                             [ 32%]
tests/test_regressions.py ....                                           [ 32%]
tests/test_render.py ....                                                [ 32%]
tests/test_root.py ..                                                    [ 32%]
tests/test_setter.py ................................................... [ 36%]
........................................................................ [ 41%]
........................................................................ [ 46%]
........................................................................ [ 51%]
........................................................................ [ 56%]
........................................................................ [ 61%]
........................................................................ [ 66%]
........................................................................ [ 71%]
........................................................................ [ 76%]
........................................................................ [ 81%]
........................................................................ [ 86%]
........................................................................ [ 91%]
........................................................................ [ 96%]
.............................................                            [100%]

=================================== FAILURES ===================================
________________________________ test_highlight ________________________________

capsys = <_pytest.capture.CaptureFixture object at 0x7ffff57db8c0>
monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x7ffff4917a80>

    def test_highlight(capsys, monkeypatch):
        try:
            import pygments  # noqa
        except ImportError:
            pytest.skip('missing pygments.')
        monkeypatch.setattr(redbaron, 'force_ipython_behavior', True)

        RedBaron("a = []").help()
        captured = capsys.readouterr()

        if tuple(map(int, pytest.__version__.split('.'))) <= (3, 3):
            out = captured[0]
        else:
            out = captured.out
>       assert out == """\
    0 -----------------------------------------------------
    \x1b[38;5;148mAssignmentNode\x1b[39m\x1b[38;5;197m(\x1b[39m\x1b[38;5;197m)\x1b[39m
    \x1b[38;5;15m  \x1b[39m\x1b[38;5;242m# identifiers: assign, assignment, assignment_, assignmentnode\x1b[39m
    \x1b[38;5;15m  \x1b[39m\x1b[38;5;15moperator\x1b[39m\x1b[38;5;197m=\x1b[39m\x1b[38;5;186m''\x1b[39m
    \x1b[38;5;15m  \x1b[39m\x1b[38;5;15mtarget\x1b[39m\x1b[38;5;15m \x1b[39m\x1b[38;5;197m->\x1b[39m
    \x1b[38;5;15m    \x1b[39m\x1b[38;5;148mNameNode\x1b[39m\x1b[38;5;197m(\x1b[39m\x1b[38;5;197m)\x1b[39m
    \x1b[38;5;15m      \x1b[39m\x1b[38;5;242m# identifiers: name, name_, namenode\x1b[39m
    \x1b[38;5;15m      \x1b[39m\x1b[38;5;15mvalue\x1b[39m\x1b[38;5;197m=\x1b[39m\x1b[38;5;186m'a'\x1b[39m
    \x1b[38;5;15m  \x1b[39m\x1b[38;5;15mannotation\x1b[39m\x1b[38;5;15m \x1b[39m\x1b[38;5;197m->\x1b[39m
    \x1b[38;5;15m    \x1b[39m\x1b[38;5;186mNone\x1b[39m
    \x1b[38;5;15m  \x1b[39m\x1b[38;5;15mvalue\x1b[39m\x1b[38;5;15m \x1b[39m\x1b[38;5;197m->\x1b[39m
    \x1b[38;5;15m    \x1b[39m\x1b[38;5;15m[\x1b[39m\x1b[38;5;15m]\x1b[39m
    """
E       AssertionError: assert '0 ----------...39m\x1b[39m\n' == '0 ----------...5m]\x1b[39m\n'
E
E         Skipping 83 identical leading characters in diff, use -v to show
E         - 39m()
E         ?           ^^^              ^^^
E         + 39m()
E         ?           ^^^              ^^^
E         -   # identifiers: assign, assignment, assignment_, assignmentnode...
E
E         ...Full output truncated (35 lines hidden), use '-vv' to show

tests/test_no_pygments.py:56: AssertionError
=============================== warnings summary ===============================
redbaron/base_nodes.py:1256
  /build/redbaron-0.9.2/redbaron/base_nodes.py:1256: SyntaxWarning: invalid escape sequence '\s'
    if re.match("^\s*%s" % indented_type, string):

redbaron/base_nodes.py:690
  /build/redbaron-0.9.2/redbaron/base_nodes.py:690: SyntaxWarning: "is" with 'str' literal. Did you mean "=="?
    if self.on_attribute is "root":

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_no_pygments.py::test_highlight - AssertionError: assert '0 ----------...39m\x1b[39m\n' == '0 ----------...5m...
================== 1 failed, 1430 passed, 2 warnings in 5.07s ==================
error: Cannot build '/nix/store/qn1fp28zpjbpmfppibnn0mmjhkj9samm-python3.13-redbaron-0.9.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6f973r86g60f9a7ws0nx6r87wxajbj1g-python3.13-redbaron-0.9.2-dist
         /nix/store/jx9vj0nsi3z4nhdgwhcmdjdk4lwijc6j-python3.13-redbaron-0.9.2
       Last 25 log lines:
       > E       AssertionError: assert '0 ----------...39m\x1b[39m\n' == '0 ----------...5m]\x1b[39m\n'
       > E
       > E         Skipping 83 identical leading characters in diff, use -v to show
       > E         - 39m()
       > E         ?           ^^^              ^^^
       > E         + 39m()
       > E         ?           ^^^              ^^^
       > E         -   # identifiers: assign, assignment, assignment_, assignmentnode...
       > E
       > E         ...Full output truncated (35 lines hidden), use '-vv' to show
       >
       > tests/test_no_pygments.py:56: AssertionError
       > =============================== warnings summary ===============================
       > redbaron/base_nodes.py:1256
       >   /build/redbaron-0.9.2/redbaron/base_nodes.py:1256: SyntaxWarning: invalid escape sequence '\s'
       >     if re.match("^\s*%s" % indented_type, string):
       >
       > redbaron/base_nodes.py:690
       >   /build/redbaron-0.9.2/redbaron/base_nodes.py:690: SyntaxWarning: "is" with 'str' literal. Did you mean "=="?
       >     if self.on_attribute is "root":
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_no_pygments.py::test_highlight - AssertionError: assert '0 ----------...39m\x1b[39m\n' == '0 ----------...5m...
       > ================== 1 failed, 1430 passed, 2 warnings in 5.07s ==================
       For full logs, run:
         nix log /nix/store/qn1fp28zpjbpmfppibnn0mmjhkj9samm-python3.13-redbaron-0.9.2.drv
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251028.08dacfc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/p6gvrb36n5dh0cdg6d77rkpapy5kc0gq-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456892
