From: "juk0de" <juk0de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fastmcp-slim-3.2.4
Date: Tue, 14 Jul 2026 06:11:54 +0000
Message-ID: <541704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541704
X-GitHub-Login: juk0de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Update `nixpkgs` to:
```
    "nixpkgs": {
      "locked": {
        "lastModified": 1783776592,
        "narHash": "sha256-UgCQzxeWI75XM8G+hPrPh+MKzEPjG3SpAj7dtqSbksA=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "e7a3ca8092b61ff85b6a45bf863ea2b2d6a661b3",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
Then `sudo nixos-rebuild boot`.

I couldn't find a build job for `fastmcp-slim-3.2.4` in Hydra (only version `3.3.1`), so I've selected "doesn't try to build".

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/4a8qv1j388kjb83jwji9xsbcn6m0p89v-python3.14-fastmcp-slim-3.2.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/amz6xl6af5v28hhgng5lbrrx6cv7sdz0-python3.14-fastmcp-slim-3.2.4
         /nix/store/blrgyq8nj7wjrpcm0r69pzf87xdkm9ld-python3.14-fastmcp-slim-3.2.4-dist
       Last 17 log lines:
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
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/jc60wzb640yg004618v4lh2k44209xv4-source
       > source root is source/fastmcp_slim
       > chmod: cannot access 'source/fastmcp_slim': No such file or directory
       For full logs, run:
         nix log /nix/store/4a8qv1j388kjb83jwji9xsbcn6m0p89v-python3.14-fastmcp-slim-3.2.4.drv
error: Cannot build '/nix/store/nssqvd22xidh7ki2rabq2q816w7xgxwf-python3.14-fastmcp-3.2.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1lv0nabgbpm7j3jfy9bj9f0aas0vdp62-python3.14-fastmcp-3.2.4
         /nix/store/5qwwjwdala30cvncchkv4x0p6ha17ck1-python3.14-fastmcp-3.2.4-dist
error: Cannot build '/nix/store/p7hfnc801fj95ff4fs3l2ywd1yx9zrax-mcp-nixos-2.4.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h91b7pz37jdcmllx1iymdpwwkfjs981n-mcp-nixos-2.4.3
         /nix/store/mxn1i5c6ljx1gd579s783g53cv6rac2s-mcp-nixos-2.4.3-dist
error: Cannot build '/nix/store/2grblvdzv296ci5yir214rsjqddp010d-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mp8y56vmdqwm8r4r6s8clb5vibjg480q-system-path
error: Cannot build '/nix/store/4410mxja9mgcdk16h3ypj37knpj9s2sn-nixos-system-homer-26.11.20260711.e7a3ca8.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pijmppri9wq0nbpayhi9xivwjwx0w4lk-nixos-system-homer-26.11.20260711.e7a3ca8
```
Full logs:
```
➜ nix log /nix/store/4a8qv1j388kjb83jwji9xsbcn6m0p89v-python3.14-fastmcp-slim-3.2.4.drv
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
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/jc60wzb640yg004618v4lh2k44209xv4-source
source root is source/fastmcp_slim
chmod: cannot access 'source/fastmcp_slim': No such file or directory
```

### Additional context

I had the same issue last week. Decided to wait a few days for the package to be fixed, but it's still broken.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.1.0, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers


@GaetanLepage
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
GitHub: https://github.com/NixOS/nixpkgs/issues/541704
