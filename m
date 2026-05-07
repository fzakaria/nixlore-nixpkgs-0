From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: awscli2
Date: Thu, 07 May 2026 12:40:17 +0000
Message-ID: <517670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517670
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

staging

### Steps to reproduce

build from staging

### Can Hydra reproduce this build failure?

https://hydra.nixos.org/build/328388189/nixlog/11

### Link to Hydra build job

_No response_

### Relevant log output
```console
building '/nix/store/xlg49ww5lnl9iagy72nvpgdrx1pndkp1-awscli2-2.34.24.drv'...
error: Cannot build '/nix/store/xlg49ww5lnl9iagy72nvpgdrx1pndkp1-awscli2-2.34.24.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8dj806v4gddszc3adiwaxiak5ji33nkq-awscli2-2.34.24
         /nix/store/913jf85kbiz0h8hy38wy82dwiwjvi4d7-awscli2-2.34.24-dist
       Last 62 log lines:
       > Sourcing python-remove-tests-dir-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing pypa-build-hook
       > Using pypaBuildPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/11yb0b9f5g787qdc65zwzr8ifv6bs384-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > patching script interpreter paths in ./configure
       > ./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/sh"
       > configure flags: --prefix=/nix/store/8dj806v4gddszc3adiwaxiak5ji33nkq-awscli2-2.34.24 --bindir=/nix/store/8dj806v4gddszc3adiwaxiak5ji33nkq-awscli2-2.34.24/bin --sbindir=/nix/store/8dj806v4gddszc3adiwaxiak5ji33nkq-awscli2-2.34.24/sbin --includedir=/nix/store/8dj806v4gddszc3adiwaxiak5ji33nkq-awscli2-2.34.24/include --mandir=/nix/store/8dj806v4gddszc3adiwaxiak5ji33nkq-awscli2-2.34.24/share/man --infodir=/nix/store/8dj806v4gddszc3adiwaxiak5ji33nkq-awscli2-2.34.24/share/info --docdir=/nix/store/8dj806v4gddszc3adiwaxiak5ji33nkq-awscli2-2.34.24/share/doc/awscli --libdir=/nix/store/8dj806v4gddszc3adiwaxiak5ji33nkq-awscli2-2.34.24/lib --libexecdir=/nix/store/8dj806v4gddszc3adiwaxiak5ji33nkq-awscli2-2.34.24/libexec --localedir=/nix/store/8dj806v4gddszc3adiwaxiak5ji33nkq-awscli2-2.34.24/share/locale
       > checking for a Python interpreter with version >= 3.8... python
       > checking for python... /nix/store/xhakx7n02lkswf92ydgkqzqzm8k3fb6b-python3-3.13.13/bin/python
       > checking for python version... 3.13
       > checking for python platform... linux
       > checking for GNU default python prefix... ${prefix}
       > checking for GNU default python exec_prefix... ${exec_prefix}
       > checking for python script directory (pythondir)... ${PYTHON_PREFIX}/lib/python3.13/site-packages
       > checking for python extension module directory (pyexecdir)... ${PYTHON_EXEC_PREFIX}/lib/python3.13/site-packages
       > checking for sqlite3... yes
       > checking for --with-install-type... system-sandbox
       > checking for --with-download-deps... Traceback (most recent call last):
       >   File "<frozen runpy>", line 198, in _run_module_as_main
       >   File "<frozen runpy>", line 88, in _run_code
       >   File "/build/source/./backends/build_system/__main__.py", line 127, in <module>
       >     main()
       >     ~~~~^^
       >   File "/build/source/./backends/build_system/__main__.py", line 123, in main
       >     parsed_args.func(parsed_args)
       >     ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
       >   File "/build/source/./backends/build_system/__main__.py", line 51, in validate
       >     validate_env(parsed_args.artifact)
       >     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/source/./backends/build_system/validate_env.py", line 39, in validate_env
       >     raise UnmetDependenciesException(unmet_deps, in_venv)
       > utils.UnmetDependenciesException: Environment requires following Python dependencies:
       >
       > jmespath (required: ('>=0.7.1', '<1.1.0')) (version installed: 1.1.0)
       >
       > We recommend using --with-download-deps flag to automatically create a virtualenv and download the dependencies.
       >
       > If you want to manage the dependencies yourself instead, run the following pip command:
       > /nix/store/xhakx7n02lkswf92ydgkqzqzm8k3fb6b-python3-3.13.13/bin/python -m pip install --prefer-binary 'jmespath>=0.7.1,<1.1.0'
       >
       > We noticed you are not in a virtualenv.
       > If not using --with-download-deps we highly recommend using a virtualenv to prevent dependencies from being installed into your global Python environment.
       > 
       > configure: error: "Python dependencies not met."
       For full logs, run:
         nix log /nix/store/xlg49ww5lnl9iagy72nvpgdrx1pndkp1-awscli2-2.34.24.drv
```
### Additional context

_No response_

### System metadata

x86

### Notify maintainers

@davegallant
@devusb
@anthonyroussel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517670
