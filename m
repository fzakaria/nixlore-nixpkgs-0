From: "Skeome" <Skeome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.13-pyliblo3 due to long type being removed in Python 3.13
Date: Fri, 29 Aug 2025 19:50:46 +0000
Message-ID: <438362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438362
X-GitHub-Login: Skeome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Install lmms or any other package that depends on pyliblo3 and rebuild system.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
skeome@nixos:~/ > sudo nixos-rebuild switch --upgrade --flake ~/nixos/#default                      

[sudo] password for skeome: 

unpacking 2 channels...

unpacking 2 channels...

building the system configuration...

evaluation warning: The option `services.xserver.displayManager.gdm.enable' defined in `/nix/store/ags4z3mwfdld7k8xm3lqm1x22ca6dgg2-source/hosts/default/configuration.nix' has been renamed to `services.displayManager.gdm.enable'.

error: builder for '/nix/store/581nsx4dcmss39wknqcp60hbzwz98mlx-python3.13-pyliblo3-0.16.3.drv' failed with exit code 1;

       last 25 log lines:

       >     ~~~~~~~~~~~~~~~~~~~~~^^

       >   File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py", line 484, in build_extensions

       >     self._build_extensions_serial()

       >     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^

       >   File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py", line 510, in _build_extensions_serial

       >     self.build_extension(ext)

       >     ~~~~~~~~~~~~~~~~~~~~^^^^^

       >   File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/build_ext.py", line 261, in build_extension

       >     _build_ext.build_extension(self, ext)

       >     ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^

       >   File "/nix/store/zqgk2yd7prv5lfhgn390kac0a396d304-python3.13-cython-3.1.2/lib/python3.13/site-packages/Cython/Distutils/build_ext.py", line 131, in build_extension

       >     new_ext = cythonize(

       >               ~~~~~~~~~^

       >         ext,force=self.force, quiet=self.verbose == 0, **options

       >         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

       >     )[0]

       >     ^

       >   File "/nix/store/zqgk2yd7prv5lfhgn390kac0a396d304-python3.13-cython-3.1.2/lib/python3.13/site-packages/Cython/Build/Dependencies.py", line 1154, in cythonize

       >     cythonize_one(*args)

       >     ~~~~~~~~~~~~~^^^^^^^

       >   File "/nix/store/zqgk2yd7prv5lfhgn390kac0a396d304-python3.13-cython-3.1.2/lib/python3.13/site-packages/Cython/Build/Dependencies.py", line 1298, in cythonize_one

       >     raise CompileError(None, pyx_file)

       > Cython.Compiler.Errors.CompileError: pyliblo3/_liblo.pyx

       >

       > ERROR Backend subprocess exited when trying to invoke build_wheel

       For full logs, run:

         nix log /nix/store/581nsx4dcmss39wknqcp60hbzwz98mlx-python3.13-pyliblo3-0.16.3.drv

error: 1 dependencies of derivation '/nix/store/7hqf5ixvbvpr6b2s2dj0n65m7blcyqgs-carla-2.5.10.drv' failed to build

error: 1 dependencies of derivation '/nix/store/hyf728id30nlzann5wf21yp4wzia1ks4-lmms-1.2.2.drv' failed to build

error: 1 dependencies of derivation '/nix/store/4wfg727zly5rv1imkjyshh7mnj6clkb4-system-path.drv' failed to build

error: 1 dependencies of derivation '/nix/store/wd6s0yp3041hr7c2i03akija9mandri1-nixos-system-nixos-25.11.20250828.dfb2f12.drv' failed to build

Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/skeome/nixos#nixosConfigurations."default".config.system.build.toplevel' --no-link' returned non-zero exit status 1.



creating build/lib.linux-x86_64-cpython-313/pyliblo3

copying pyliblo3/__init__.py -> build/lib.linux-x86_64-cpython-313/pyliblo3

copying pyliblo3/_liblo.pyi -> build/lib.linux-x86_64-cpython-313/pyliblo3

running build_ext

[1/1] Cythonizing pyliblo3/_liblo.pyx



Error compiling Cython file:

------------------------------------------------------------

...

        cdef char t = ord(_decode(type)[0])



        if t == 'i':

            lo_message_add_int32(self._message, int(value))

        elif t == 'h':

            lo_message_add_int64(self._message, long(value))

                                                ^

------------------------------------------------------------



pyliblo3/_liblo.pyx:974:48: undeclared name not builtin: long

Traceback (most recent call last):

  File "/nix/store/nrl3lkmlqsxf2v2wk50kffbk1v8zl8vv-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_>

    main()

    ~~~~^^

  File "/nix/store/nrl3lkmlqsxf2v2wk50kffbk1v8zl8vv-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_>

    json_out["return_val"] = hook(**hook_input["kwargs"])

                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^

  File "/nix/store/nrl3lkmlqsxf2v2wk50kffbk1v8zl8vv-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_>

    return _build_backend().build_wheel(

           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^

        wheel_directory, config_settings, metadata_directory

        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    )

    ^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta>

    return _build(['bdist_wheel'])

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta>

    return self._build_with_temp_dir(

           ~~~~~~~~~~~~~~~~~~~~~~~~~^

        cmd,

        ^^^^

    ...<3 lines>...

        self._arbitrary_args(config_settings),

        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    )

    ^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta>

    self.run_setup()

    ~~~~~~~~~~~~~~^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta>

    exec(code, locals())

    ~~~~^^^^^^^^^^^^^^^^

  File "<string>", line 74, in <module>

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.p>

    return distutils.core.setup(**attrs)

           ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils>

    return run_commands(dist)

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils>

    dist.run_commands()

    ~~~~~~~~~~~~~~~~~^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils>

    self.run_command(cmd)

    ~~~~~~~~~~~~~~~~^^^^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py", >

    super().run_command(command)

    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils>

    cmd_obj.run()

    ~~~~~~~~~~~^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/bd>

    self.run_command("build")

    ~~~~~~~~~~~~~~~~^^^^^^^^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils>

    self.distribution.run_command(command)

    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py", >

    super().run_command(command)

    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils>

    cmd_obj.run()

    ~~~~~~~~~~~^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils>

    self.run_command(cmd_name)

    ~~~~~~~~~~~~~~~~^^^^^^^^^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils>

    self.distribution.run_command(command)

    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py", >

    super().run_command(command)

    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils>

    cmd_obj.run()

    ~~~~~~~~~~~^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/bu>

    _build_ext.run(self)

    ~~~~~~~~~~~~~~^^^^^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils>

    self.build_extensions()

    ~~~~~~~~~~~~~~~~~~~~~^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils>

    self._build_extensions_serial()

    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils>

    self.build_extension(ext)

    ~~~~~~~~~~~~~~~~~~~~^^^^^

  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/bu>

    _build_ext.build_extension(self, ext)

    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^

  File "/nix/store/zqgk2yd7prv5lfhgn390kac0a396d304-python3.13-cython-3.1.2/lib/python3.13/site-packages/Cython/Distutils/build_ext>

    new_ext = cythonize(

              ~~~~~~~~~^

        ext,force=self.force, quiet=self.verbose == 0, **options

        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    )[0]

    ^

  File "/nix/store/zqgk2yd7prv5lfhgn390kac0a396d304-python3.13-cython-3.1.2/lib/python3.13/site-packages/Cython/Build/Dependencies.>

    cythonize_one(*args)

    ~~~~~~~~~~~~~^^^^^^^

  File "/nix/store/zqgk2yd7prv5lfhgn390kac0a396d304-python3.13-cython-3.1.2/lib/python3.13/site-packages/Cython/Build/Dependencies.>

    raise CompileError(None, pyx_file)

Cython.Compiler.Errors.CompileError: pyliblo3/_liblo.pyx



ERROR Backend subprocess exited when trying to invoke build_wheel
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11.20250809.85dbfc7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/store/c39q7pww80997lz0fyqxpvsr29q6f7ld-source`

### Notify maintainers

Suggested fix: change long(value) to int(value)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438362
