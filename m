From: "alibabashack" <alibabashack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pdfium: missing PDFiumConfig.cmake since migration from pdfium-binaries
Date: Sun, 11 Oct 2026 10:15:55 +0000
Message-ID: <572760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572760
X-GitHub-Login: alibabashack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since the new approach of building pdfium libraries from source (#513864), the pdfium or pdfium.dev packages do not seem to contain a PDFiumConfig.cmake anymore, effectively breaking my CMake based use of the library.

### Steps to reproduce

1. Create a CMake based C++ project depending on pdfium using `buildInputs = [ pkgs.pdfium.dev ];`.
2. Try to import pdfium in your CMakeLists.txt via `find_package(PDFium REQUIRED)`

This fail with:

```
By not providing "FindPDFium.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "PDFium", but
  CMake did not find one.

  Could not find a package configuration file provided by "PDFium" with any
  of the following names:

    PDFium.cps
    pdfium.cps
    PDFiumConfig.cmake
    pdfium-config.cmake
```

### Expected behaviour

CMake should find the library and its headers during `find_package(PDFium REQUIRED)`. (This works with pdfium-binaries on 26.05.)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.05 (Yarara), 26.05.20260812.9f78f44`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/g7zjvyb4yam5yrjkgf3p6z63rmyqjcmj-source`

My project consuming the pdfium library is a flake with the following nixpkgs lock:
    "nixpkgs": {
      "locked": {
        "lastModified": 1791456040,
        "narHash": "sha256-H83yz/do+hjOO0uujHyH8RgtIQP2v7Mw+cLwcZK/xKc=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "e7439b6b14ad3cc35d05608ebca9bce01a25f5f8",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },

### Notify maintainers

@booxter


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572760
