From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.spacy
Date: Wed, 18 Feb 2026 17:14:09 +0000
Message-ID: <491816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491816
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Checkout nixpkgs master.
2. Try to build `python313Packages.spacy`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/321967805

### Relevant log output

```console
...
Successfully built spacy-3.8.11-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/spacy-3.8.11...OK
Repacking wheel as ./spacy-3.8.11-cp313-cp313-linux_x86_64.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 6 minutes 29 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spacy-3.8.11-cp313-cp313-linux_x86_64.whl
  - typer-slim not installed
```

### Additional context

This build was broken by replacing typer-slim with typer in https://github.com/NixOS/nixpkgs/pull/491060. Upstream spaCy [depends on typer-slim](https://github.com/explosion/spaCy/blob/c1e7cb2ebf387a833d56e3b0bee23788d54b1448/requirements.txt#L12), although it looks like there's [an attempt to change that](https://github.com/explosion/spaCy/pull/13922). 

spaCy used to build because, even though the nix package declared [`typer`](https://github.com/NixOS/nixpkgs/blob/02263f46911178e286242786fd6ea1d229583fbb/pkgs/development/python-modules/spacy/default.nix#L88) (not `typer-slim`) as a dependency, the nix `typer` package was actually `typer-slim` with a few optional dependencies enabled so the package name matched.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-zen1, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`

### Notify maintainers

@sarahec 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/491816
