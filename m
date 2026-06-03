From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Pakages.ultralytics: missing optional deps
Date: Wed, 03 Jun 2026 16:17:16 +0000
Message-ID: <527648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527648
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Currently the package does not provide the optional dependencies that are needed to do model exports.

### Steps to reproduce

Open https://github.com/ultralytics/ultralytics/blob/main/pyproject.toml#L81

### Expected behaviour

Adding them would avoid user to manually provide them or witness issues with the package.

```nix
  dependencies = with python3Packages; [
    ilo
    pyserial
    opencv-python
    pyside6
    numpy
    torch
    ultralytics
  ] ++ /* ultralytics optional deps */ [
    onnx
    onnxruntime
    onnxslim
    packaging
  ];
```

becomes

```nix
  dependencies = with python3Packages; [
    ilo
    pyserial
    opencv-python
    pyside6
    numpy
    torch
    ultralytics
  ] ++ ultralytics.optional-depenencies.export-base;
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@osbm @mana-byte

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527648
