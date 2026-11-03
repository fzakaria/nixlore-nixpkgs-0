From: "koberbe" <koberbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.apache-beam: broken build -> pillow version to high
Date: Tue, 03 Nov 2026 09:09:47 +0000
Message-ID: <582599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582599
X-GitHub-Login: koberbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The package `python313Packages.apache-beam` requires a `python313Packages.pillow` version of `<13, >=12.1.1`.

`pillow` has recently been bumped on `nixos-26.05`: https://github.com/NixOS/nixpkgs/commit/42d6623846013d26dae31ae953076f6e326d46cb

### Steps to reproduce

`nix build .#legacyPackages.x86_64-linux.python313Packages.apache-beam`

### Minimal reproducer
```nix

```
### Expected behaviour

Successful build

### Screenshots

_No response_

### Relevant log output
```console
nix-repl> :b legacyPackages.x86_64-linux.python313Packages.apache-beam
error: Cannot build '/nix/store/h8addj3azllm5n9l9qrm11casv4kvvkk-python3.13-apache-beam-2.73.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/rzxcjqxw5qscxzx4fdsqxk86cp00xj7h-python3.13-apache-beam-2.73.0
         /nix/store/vgslx0m0c4css38hbb1pkq8g41cdq7c7-python3.13-apache-beam-2.73.0-dist
       Last 25 log lines:
       > adding 'apache_beam/yaml/yaml_transform_unit_test.py'
       > adding 'apache_beam/yaml/yaml_udf_test.py'
       > adding 'apache_beam/yaml/yaml_utils.py'
       > adding 'apache_beam/yaml/yaml_utils_test.py'
       > adding 'apache_beam/yaml/examples/__init__.py'
       > adding 'apache_beam/yaml/examples/testing/__init__.py'
       > adding 'apache_beam/yaml/examples/testing/examples_test.py'
       > adding 'apache_beam/yaml/examples/testing/input_data.py'
       > adding 'apache_beam-2.73.0.dist-info/METADATA'
       > adding 'apache_beam-2.73.0.dist-info/WHEEL'
       > adding 'apache_beam-2.73.0.dist-info/top_level.txt'
       > adding 'apache_beam-2.73.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built apache_beam-2.73.0-cp313-cp313-linux_x86_64.whl
       > Finished creating a wheel...
       > /build/source/sdks/python/dist /build/source/sdks/python
       > Unpacking to: unpacked/apache_beam-2.73.0...OK
       > Repacking wheel as ./apache_beam-2.73.0-cp313-cp313-linux_x86_64.whl...OK
       > /build/source/sdks/python
       > Finished executing pypaBuildPhase
       > buildPhase completed in 3 minutes 28 seconds
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for apache_beam-2.73.0-cp313-cp313-linux_x86_64.whl
       >   - pillow<13,>=12.1.1 not satisfied by version 13.0.0
       For full logs, run:
         nix log /nix/store/h8addj3azllm5n9l9qrm11casv4kvvkk-python3.13-apache-beam-2.73.0.drv
```
### Additional context

_No response_

### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-147-generic, Ubuntu, 24.04.5 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/hy1slvj65vs0idcv1s68f80ydx22hsxp-nixpkgs-26.05/nixpkgs`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582599
