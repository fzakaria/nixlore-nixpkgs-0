From: "wvffle" <wvffle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.pycrdt-websocket: fails to build due to pycrdt-store missing
Date: Thu, 02 Oct 2025 07:46:51 +0000
Message-ID: <447939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447939
X-GitHub-Login: wvffle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

While installing python313Packages.pycrdt-websocket, it fails with a build error message:

```
Checking runtime dependencies for pycrdt_websocket-0.16.0-py3-none-any.whl
  - pycrdt-store not installed
```

### Steps to reproduce

```sh
nix-shell -p python313Packages.pycrdt-websocket
```

### Expected behaviour

Should install just fine

### Screenshots

_No response_

### Relevant log output

```console
this derivation will be built:
  /nix/store/lfsl5jvdjpvrlh3v6x6wk02fzpr304dg-python3.13-pycrdt-websocket-0.16.0.drv
building '/nix/store/lfsl5jvdjpvrlh3v6x6wk02fzpr304dg-python3.13-pycrdt-websocket-0.16.0.drv'...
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
unpacking source archive /nix/store/pym557910x2zrvfrn01mljir7icz3xdz-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/yjs_client_2.js"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pycrdt_websocket-0.16.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pycrdt_websocket-0.16.0-py3-none-any.whl
  - pycrdt-store not installed
error: builder for '/nix/store/lfsl5jvdjpvrlh3v6x6wk02fzpr304dg-python3.13-pycrdt-websocket-0.16.0.drv' failed with exit code 1;
       last 25 log lines:
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/pym557910x2zrvfrn01mljir7icz3xdz-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/yjs_client_2.js"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built pycrdt_websocket-0.16.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for pycrdt_websocket-0.16.0-py3-none-any.whl
       >   - pycrdt-store not installed
       For full logs, run:
         nix log /nix/store/lfsl5jvdjpvrlh3v6x6wk02fzpr304dg-python3.13-pycrdt-websocket-0.16.0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5, NixOS, 25.11 (Xantusia), 25.11.20250913.c23193b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/lvwgkdy9nrki8qcrdsqnpfrk7562m1dc-source`

### Notify maintainers

@GaetanLepage @natsukium @thomasjm

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447939
