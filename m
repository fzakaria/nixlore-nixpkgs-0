From: "witchwildterror" <witchwildterror@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.13-cypari2
Date: Tue, 24 Feb 2026 17:19:09 +0000
Message-ID: <493718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493718
X-GitHub-Login: witchwildterror
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. update to the latest nixos-unstable commit (2fc6539b481e1d2569f25f8799236694180c0993)
2. install pkgs.sage (cypari2 is its dependency)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322178912

### Relevant log output

```console
$ sudo nixos-rebuild boot
building the system configuration...
error: Cannot build '/nix/store/y67crzqqwy5za4y8gwcsqm3jqjv3b0c4-python3.13-cypari2-2.2.4.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/fdjbwm8sprn6z0rrqc3iz8k1qspa56dy-python3.13-cypari2-2.2.4-dist
         /nix/store/p7m8cv930wm7vv66n2jydw9snvrs8djf-python3.13-cypari2-2.2.4
       Last 22 log lines:
       > Sourcing python-remove-tests-dir-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing setuptools-build-hook
       > Using setuptoolsBuildPhase
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/ychsrigk7zvgcgl1k5x4j268qzi4pm28-cypari2-2.2.4.tar.gz
       > source root is cypari2-2.2.4
       > setting SOURCE_DATE_EPOCH to timestamp 1761921560 of file "cypari2-2.2.4/uv.lock"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing setuptoolsBuildPhase
       > /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13: can't open file '/build/cypari2-2.2.4/setup.py': [Errno 2] No such file or directory
       For full logs, run:
         nix log /nix/store/y67crzqqwy5za4y8gwcsqm3jqjv3b0c4-python3.13-cypari2-2.2.4.drv
$ nix log /nix/store/y67crzqqwy5za4y8gwcsqm3jqjv3b0c4-python3.13-cypari2-2.2.4.drv | cat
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
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ychsrigk7zvgcgl1k5x4j268qzi4pm28-cypari2-2.2.4.tar.gz
source root is cypari2-2.2.4
setting SOURCE_DATE_EPOCH to timestamp 1761921560 of file "cypari2-2.2.4/uv.lock"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing setuptoolsBuildPhase
/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13: can't open file '/build/cypari2-2.2.4/setup.py': [Errno 2] No such file or directory
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.2, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`
```

### Notify maintainers

@timokau @7c6f434c @collares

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493718
