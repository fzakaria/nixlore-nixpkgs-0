From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.oracledb
Date: Wed, 27 Aug 2025 11:52:33 +0000
Message-ID: <437487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437487
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix shell "github:NixOS/nixpkgs/nixos-unstable#python313Packages.oracledb"`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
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
unpacking source archive /nix/store/i0sxa0lap0jxnaaq48aam8klyiyfj1p2-oracledb-3.3.0.tar.gz
source root is oracledb-3.3.0
setting SOURCE_DATE_EPOCH to timestamp 1753826662 of file "oracledb-3.3.0/setup.cfg"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
writing src/oracledb.egg-info/PKG-INFO
writing dependency_links to src/oracledb.egg-info/dependency_links.txt
writing requirements to src/oracledb.egg-info/requires.txt
writing top-level names to src/oracledb.egg-info/top_level.txt
reading manifest file 'src/oracledb.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching 'src/oracledb/impl/thick/odpi/test'
no previously-included directories found matching 'src/oracledb/impl/thick/odpi/samples'
adding license file 'LICENSE.txt'
adding license file 'THIRD_PARTY_LICENSES.txt'
adding license file 'NOTICE.txt'
writing manifest file 'src/oracledb.egg-info/SOURCES.txt'

ERROR Missing dependencies:
        cython==3.1
```

### Additional context

Reproduced on `x86_64-linux` and `aarch64-darwin`.

Affects all of `python3Packages.oracledb`, `python312Packages.oracledb`, and `python313Packages.oracledb`.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.10, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`
```

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`
 ```

### Notify maintainers

@harvidsen 
@mweinelt @fabaff @r-ryantm (apologies for tagging - I know you're not the maintainers, but the stated maintainer hasn't committed to this package since introducing it)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437487
