From: "anglesideangle" <anglesideangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel_8: Incompatible with buildBazelPackage due to missing enableNixHacks argument
Date: Fri, 26 Sep 2025 03:40:21 +0000
Message-ID: <446225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446225
X-GitHub-Login: anglesideangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The args attrset in `pkgs.buildBazelPackage` requires a `bazel` field, in which the user specifies the bazel version to use.

```nix
buildBazelPackage {
    pname = "";
    version = "...";
    src = ...;
    bazel = my_bazel_pkg;
}
```

Internally, `pkgs/build-support/build-bazel-package/default.nix` contains:

```nix
nativeBuildInputs = fBuildAttrs.nativeBuildInputs or [ ] ++ [
  (bazel.override { enableNixHacks = true; })
];
```

which requires all bazel packages to accept an `enableNixHacks` argument.

`bazel_8` currently does not accept `enableNixHacks`, making it incompatible with `buildBazelPackage`

### Steps to reproduce

Call `buildBazelPackage` with `bazel = bazel_8`.

### Expected behaviour

`bazel_8` should accept an `enableNixHacks` boolean to support `buildBazelPackage`.

### Screenshots

_No response_

### Relevant log output

```console
error: function 'anonymous lambda' called with unexpected argument 'enableNixHacks'
       at /nix/store/yw0wijix50n0y2ii15sk8kvnwgalpq6f-source/pkgs/by-name/ba/bazel_8/package.nix:1:1:
```

### Additional context

I'm not sure if this missing argument is intentional or not? The `bazel_8` directory contains a `bazelPackage` derivation, but I don't believe that is exported for use beyond internal tests for `bazel_8`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.11 (Xantusia), 25.11.20250921.554be64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/yw0wijix50n0y2ii15sk8kvnwgalpq6f-source`

### Notify maintainers

@mboes @uri-canva @avdv @olebedev @groodt @aherrmann @ylecornec @boltzmannrain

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
GitHub: https://github.com/NixOS/nixpkgs/issues/446225
