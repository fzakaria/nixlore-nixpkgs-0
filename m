From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.bitsandbytes: Build requires "transitive" compilers from torch source - fails with torch-bin; Missing dependency ninja
Date: Wed, 29 Oct 2025 18:10:08 +0000
Message-ID: <454501.c3462952124@nixpkgs.nixlore.dev>
In-Reply-To: <454501@nixpkgs.nixlore.dev>
References: <454501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454501#issuecomment-3462952124
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT it's not `bitsandbytes` requiring ninja.
At first I thought it was torch's build dependencies being pulled in

`--requirement requirements-build.txt`
https://github.com/pytorch/pytorch/blob/eae701cad03feb87908107cb5246d9e13a9d426e/requirements.txt#L4
`ninja`
https://github.com/pytorch/pytorch/blob/main/requirements-build.txt#L4

https://github.com/pytorch/pytorch/blob/eae701cad03feb87908107cb5246d9e13a9d426e/pyproject.toml#L27

But after doing a deeper dive it looks like `scikit-build-core` should come with `ninja`
```
$ python -m scikit_build_core.build requires
[
  "cmake>=3.15",
  "ninja>=1.5",
  "scikit-build-core"
]
```
https://scikit-build-core.readthedocs.io/en/latest/reference/cli.html#build-requirements

https://scikit-build-core.readthedocs.io/en/latest/configuration/index.html#cmake-and-ninja-minimum-versions

> You also need to add `cmake` and either `make` or `ninja` to your build: table.
https://scikit-build-core.readthedocs.io/en/latest/guide/faqs.html#making-a-conda-recipe
```
[nixbld@localhost:/var/lib/cntr/build/source]$ /nix/store/4bzq8jq48q4qibxydbfy496xcrjanw5f-python3.13-build-1.3.0/bin/pyproject-build --no-isolation --outdir dist/ --wheel -Ccmake.args=-DCOMPUTE_BACKEND:STRING=cuda -Ccmake.args=-DCUDA_HOST_COMPILER=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/c++ -Ccmake.args=-DCMAKE_CUDA_HOST_COMPILER=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/c++ -Ccmake.args=-DCUDAToolkit_INCLUDE_DIR=/nix/store/1aig37pzarbvnymg0rf4i9vjbr9c182k-cuda-redist-12.8/include -Ccmake.args=-DCUDAToolkit_ROOT=/nix/store/1aig37pzarbvnymg0rf4i9vjbr9c182k-cuda-redist-12.8 -x
* Building wheel...
running bdist_wheel
running build
running build_py
running build_cmake
Traceback (most recent call last):
  File "/nix/store/436hp1arg079l5q1l5pifk6mzzj4bcwn-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
    main()
    ~~~~^^
  File "/nix/store/436hp1arg079l5q1l5pifk6mzzj4bcwn-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/436hp1arg079l5q1l5pifk6mzzj4bcwn-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 280, in build_wheel
    return _build_backend().build_wheel(
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        wheel_directory, config_settings, metadata_directory
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 432, in build_wheel
    return _build(['bdist_wheel'])
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 423, in _build
    return self._build_with_temp_dir(
           ~~~~~~~~~~~~~~~~~~~~~~~~~^
        cmd,
        ^^^^
    ...<3 lines>...
        self._arbitrary_args(config_settings),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 404, in _build_with_temp_dir
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 33, in <module>
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.py", line 115, in setup
    return distutils.core.setup(**attrs)
           ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/core.py", line 186, in setup
    return run_commands(dist)
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/core.py", line 202, in run_commands
    dist.run_commands()
    ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py", line 1002, in run_commands
    self.run_command(cmd)
    ~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py", line 1102, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py", line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/bdist_wheel.py", line 370, in run
    self.run_command("build")
    ~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py", line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py", line 1102, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py", line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/command/build.py", line 135, in run
    self.run_command(cmd_name)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py", line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py", line 1102, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py", line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File "<string>", line 24, in run
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py", line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py", line 1102, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/a53syg4q2wk1jhw24gqnib37pkgacndy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py", line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File "/nix/store/6cw34sd4f6icww7lmswvqpb70xcclsq5-python3.13-scikit-build-core-0.11.5/lib/python3.13/site-packages/scikit_build_core/setuptools/build_cmake.py", line 166, in run
    builder.configure(
    ~~~~~~~~~~~~~~~~~^
        name=dist.get_name(),
        ^^^^^^^^^^^^^^^^^^^^^
    ...<3 lines>...
        configure_args=configure_args,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/6cw34sd4f6icww7lmswvqpb70xcclsq5-python3.13-scikit-build-core-0.11.5/lib/python3.13/site-packages/scikit_build_core/builder/builder.py", line 191, in configure
    local_def = set_environment_for_gen(
        current_gen, self.config.cmake, self.config.env, self.settings.ninja
    )
  File "/nix/store/6cw34sd4f6icww7lmswvqpb70xcclsq5-python3.13-scikit-build-core-0.11.5/lib/python3.13/site-packages/scikit_build_core/builder/generator.py", line 135, in set_environment_for_gen
    raise NinjaNotFoundError(msg)
scikit_build_core.errors.NinjaNotFoundError: Ninja or make is required to build

ERROR Backend subprocess exited when trying to invoke build_wheel
```
---

And as you say using `torch-bin` to build other libraries isn't really a supported use-case.
Since you're already deviating with an overlay you can update your python section to this for the time being:
```nix
                (py-final: py-prev: {
                  torch = py-prev.torch-bin.overrideAttrs (old: {
                    passthru = (old.passthru or { }) // {
                      cudaSupport = true;
                      rocmSupport = false;
                      cudaPackages = prev.cudaPackages;
                    };
                  });
                  bitsandbytes = py-prev.bitsandbytes.overrideAttrs (old: {
                    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ py-prev.ninja ];
                  );
                })
```
