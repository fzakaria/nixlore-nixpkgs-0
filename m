From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] awscli2: fix urllib3 dependency with urllib3 2.7.0
Date: Mon, 14 Sep 2026 10:32:29 +0000
Message-ID: <563165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563165
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build failure on staging-26.05 due to recent urllib3 bump https://github.com/NixOS/nixpkgs/pull/524510
```
error: Cannot build '/nix/store/clwh3cy27bdvrg1nh6jfqx4xwm46mjn4-awscli2-2.34.24.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/f1ha6piq3rmmf2qs51fpj2yip3jq69si-awscli2-2.34.24-dist
         /nix/store/zasbbfq3hr6dlg3zdxy4lpfz8aiymkiv-awscli2-2.34.24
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
       > ./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/7n1hai8jk6vgc967drgkqi6k7j6ff28q-bash-5.3p9/bin/sh"
       > configure flags: --prefix=/nix/store/zasbbfq3hr6dlg3zdxy4lpfz8aiymkiv-awscli2-2.34.24 --bindir=/nix/store/zasbbfq3hr6dlg3zdxy4lpfz8aiymkiv-awscli2-2.34.24/bin --sbindir=/nix/store/zasbbfq3hr6dlg3zdxy4lpfz8aiymkiv-awscli2-2.34.24/sbin --includedir=/nix/store/zasbbfq3hr6dlg3zdxy4lpfz8aiymkiv-awscli2-2.34.24/include --mandir=/nix/store/zasbbfq3hr6dlg3zdxy4lpfz8aiymkiv-awscli2-2.34.24/share/man --infodir=/nix/store/zasbbfq3hr6dlg3zdxy4lpfz8aiymkiv-awscli2-2.34.24/share/info --docdir=/nix/store/zasbbfq3hr6dlg3zdxy4lpfz8aiymkiv-awscli2-2.34.24/share/doc/awscli --libdir=/nix/store/zasbbfq3hr6dlg3zdxy4lpfz8aiymkiv-awscli2-2.34.24/lib --libexecdir=/nix/store/zasbbfq3hr6dlg3zdxy4lpfz8aiymkiv-awscli2-2.34.24/libexec --localedir=/nix/store/zasbbfq3hr6dlg3zdxy4lpfz8aiymkiv-awscli2-2.34.24/share/locale
       > checking for a Python interpreter with version >= 3.8... python
       > checking for python... /nix/store/9r02ykx9y35lf4gk6gc30gnag1y8ncp7-python3-3.13.15/bin/python
       > checking for python version... 3.13
       > checking for python platform... linux
       > checking for GNU default python prefix... ${prefix}
       > checking for GNU default python exec_prefix... ${exec_prefix}
       > checking for python script directory (pythondir)... ${PYTHON_PREFIX}/lib/python3.13/site-packages
       > checking for python extension module directory (pyexecdir)... ${PYTHON_EXEC_PREFIX}/lib/python3.13/site-packages
       > checking for sqlite3... yes
       > checking for --with-install-type... system-sandbox
       > checking for --with-download-deps... Traceback (most recent call last):
       >   File "<frozen runpy>", line 203, in _run_module_as_main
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
       > urllib3 (required: ('>=1.25.4', '<=2.6.3')) (version installed: 2.7.0)
       >
       > We recommend using --with-download-deps flag to automatically create a virtualenv and download the dependencies.
       >
       > If you want to manage the dependencies yourself instead, run the following pip command:
       > /nix/store/9r02ykx9y35lf4gk6gc30gnag1y8ncp7-python3-3.13.15/bin/python -m pip install --prefer-binary 'urllib3>=1.25.4,<=2.6.3'
       >
       > We noticed you are not in a virtualenv.
       > If not using --with-download-deps we highly recommend using a virtualenv to prevent dependencies from being installed into your global Python environment.
       > 
       > configure: error: "Python dependencies not met."
       For full logs, run:
         nix log /nix/store/clwh3cy27bdvrg1nh6jfqx4xwm46mjn4-awscli2-2.34.24.drv
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563165
base-commit: 745421643908efeb8bd980366764ad70ab3d4833
