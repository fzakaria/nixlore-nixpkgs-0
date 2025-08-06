From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sane-backends-1.4.0: hang on lt-scanimage: trying to stop scanner
Date: Wed, 06 Aug 2025 18:23:13 +0000
Message-ID: <431528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431528
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Building sane-backends hangs on trying to stop scanner:
building sane-backends-1.4.0 (installCheckPhase): lt-scanimage: trying to stop scanner

### Steps to reproduce

try and install sane-backends.

### Expected behaviour

builds sane-backends

### Screenshots

_No response_

### Relevant log output

```console
building '/nix/store/cilq9pfa8rlkl81wwnrmszcrrar2h2rr-sane-backends-1.4.0.drv'...
[1/4/36 built, 1 copied (0.2/0.3 MiB), 0.1 MiB DL] building sane-backends-1.4.0 (installCheckPhase): lt-scanimage: trying to stop scanner
```

### Additional context

  nixpkgs.overlays = [
    (final: prev: {
      sane-backends = prev.sane-backends.overrideAttrs (old: {
        doInstallCheck = false; # skip installCheckPhase
      });
    })
  ];
this works but then causes rebuild of libreoffice which I dont want to do every time :)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8-zen1, NixOS, 25.11 (Xantusia), 25.11.20250805.18b8309`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bffkb8x1am90017k3y6c3vwrqwqxkf9x-source`

### Notify maintainers

@symphorien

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431528
