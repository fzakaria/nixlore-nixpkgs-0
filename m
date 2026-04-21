From: "jkorinth" <jkorinth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kicad: compress step uses zip instead of zstd for stpZ compression
Date: Tue, 21 Apr 2026 13:23:07 +0000
Message-ID: <512090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512090
X-GitHub-Login: jkorinth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

If `compressStep` is active, all `.step` 3D models from the KiCAD standard library are compressed via `zip` into `.stpZ` files, but KiCAD 10 expects `.stpZ` files to be `zstd` compressed instead and gives an error message at load time; this leads to the models missing from 3D models exported from KiCAD.

### Steps to reproduce

1. Install `kicad` from nixpkgs-unstable.
2. Run `kicad`, open "Footprint Editor", pick one of the default models, e.g., `Resistor_SMD/R_0603_Metric`.
3. Open View -> 3D Viewer: there is no 3D model of the resistor.

### Expected behaviour

There should be a model for the resistor component shown.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

**Workaround:** use `pkgs.kicad.override { compressStep = false; }`.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.05 (Warbler), 25.05.20260102.ac62194`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/3p306srz83h9z9v0ma9xcxb8y8cdxkxj-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512090
