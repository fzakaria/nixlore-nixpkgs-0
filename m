From: "eiis1000" <eiis1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: marimo
Date: Fri, 27 Feb 2026 01:27:35 +0000
Message-ID: <494545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494545
X-GitHub-Login: eiis1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Just `nix shell nixpkgs/nixos-unstable#marimo` will fail immediately on the latest unstable.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322261463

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
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/w9kdy6p1v804l5z1kgpvyr7imy2m3bby-marimo-0.19.4.tar.gz
source root is marimo-0.19.4
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "marimo-0.19.4/pyproject.toml"
Running phase: patchPhase
applying patch /nix/store/69j73zfr6z94mkqlgg3hya8vhwsirpb0-uv-build.patch
patching file pyproject.toml
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file pyproject.toml.rej
```
### Additional context

This is likely due to the `uv-build <0.10.0` requirement.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05.20260223.2fc6539`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.11, nixos-hardware"`
 - nixpkgs: `/nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source`

### Notify maintainers

@akshayka @dmadisetti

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494545
