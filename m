From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.pynng
Date: Tue, 09 Sep 2025 21:49:53 +0000
Message-ID: <441596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441596
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Run `nix-build -A python313Packages.pynng`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305924141

### Relevant log output
```console
* Getting build dependencies for wheel...
~~~building with ninja~~~
toml section missing 'pyproject.toml does not contain a tool.setuptools_scm section'
Traceback (most recent call last):
  File "/nix/store/3xdk6zw7wldgi7lvrswyj9d5r846n5yb-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_integration/pyproject_reading.py", line 57, in read_pyproject
    section = defn.get("tool", {})[tool_name]
              ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
KeyError: 'setuptools_scm'
Traceback (most recent call last):
  File "/nix/store/nrl3lkmlqsxf2v2wk50kffbk1v8zl8vv-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
    main()
    ~~~~^^
  File "/nix/store/nrl3lkmlqsxf2v2wk50kffbk1v8zl8vv-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nrl3lkmlqsxf2v2wk50kffbk1v8zl8vv-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 168, in <module>
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.py", line 115, in setup
    return distutils.core.setup(**attrs)
           ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/core.py", line 148, in setup
    _setup_distribution = dist = klass(attrs)
                                 ~~~~~^^^^^^^
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py", line 321, in __init__
    _Distribution.__init__(self, dist_attrs)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py", line 309, in __init__
    self.finalize_options()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py", line 784, in finalize_options
    ep(self)
    ~~^^^^^^
  File "/nix/store/3xdk6zw7wldgi7lvrswyj9d5r846n5yb-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_integration/setuptools.py", line 157, in infer_version
    _assign_version(dist, config)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/3xdk6zw7wldgi7lvrswyj9d5r846n5yb-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_integration/setuptools.py", line 74, in _assign_version
    maybe_version = _get_version(config, force_write_version_files=True)
  File "/nix/store/3xdk6zw7wldgi7lvrswyj9d5r846n5yb-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_get_version_impl.py", line 105, in _get_version
    parsed_version = parse_version(config)
  File "/nix/store/3xdk6zw7wldgi7lvrswyj9d5r846n5yb-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_get_version_impl.py", line 62, in parse_version
    _read_pretended_version_for(config)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File "/nix/store/3xdk6zw7wldgi7lvrswyj9d5r846n5yb-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_overrides.py", line 291, in _read_pretended_version_for
    return version.meta(tag=pretended, preformatted=True, config=config)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3xdk6zw7wldgi7lvrswyj9d5r846n5yb-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/version.py", line 261, in meta
    parsed_version = _v.NonNormalizedVersion(tag)
  File "/nix/store/3xdk6zw7wldgi7lvrswyj9d5r846n5yb-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_version_cls.py", line 33, in __init__
    super().__init__(version)
    ~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/b8glrq02m0qpm8jss0fd41dhm54albhb-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/version.py", line 202, in __init__
    raise InvalidVersion(f"Invalid version: {version!r}")
packaging.version.InvalidVersion: Invalid version: '0.8.1-unstable-2025-05-14'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`

### Notify maintainers

@afermg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441596
