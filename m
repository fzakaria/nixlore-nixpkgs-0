From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: freecad
Date: Thu, 16 Jul 2026 21:58:15 +0000
Message-ID: <542724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542724
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Use latest nixos-unstable (e.g. 753cc8a3a87467296ddd1fa93f0cc3e81120ee46)
2. Apply https://github.com/NixOS/nixpkgs/pull/537721 to fix vtk build
3. nix-build -A freecad

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

_No response_

### Relevant log output

```console
substituteStream() in derivation freecad-1.1.1: ERROR: pattern TryExec=freecad-thumbnailer doesn't match anything in file '/nix/store/mma3fbawlprvp2wr2vfkwbj55vadkzig-freecad-1.1.1/share/thumbnailers/FreeCAD.thumbnailer'
```

### Additional context

Running with `--keep-failed`, `share/thumbnailers/FreeCAD.thumbnailer` is suspiciously present but empty (size zero); it’s unclear to me why it’s empty. The substitution was added in https://github.com/NixOS/nixpkgs/pull/480060

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260711.e7a3ca8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`

### Notify maintainers

@srounce @LordGrimmauld

cc @ilkecan as author of the likely-causal PR.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542724
