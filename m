From: "jollyroger182" <jollyroger182@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.anki-mac-helper: incorrect version causes `anki` failure on aarch64-darwin
Date: Wed, 09 Sep 2026 06:11:31 +0000
Message-ID: <561508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561508
X-GitHub-Login: jollyroger182
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `anki-mac-helper` Python package is versioned incorrectly; [PyPI](https://pypi.org/project/anki-mac-helper/) shows that the package version is 0.1.1 (as of time of writing), but [this line](https://github.com/NixOS/nixpkgs/blob/4170b86f2004994e13c3f643f6c9062ff2481689/pkgs/development/python-modules/anki-mac-helper/default.nix#L12) incorrectly inherits its version from `anki`. This causes an error on macOS when trying to run `anki`.

### Steps to reproduce

1. On macOS, run `nix run nixpkgs#anki`

### Expected behaviour

Anki is supposed to start.

### Screenshots

_No response_

### Relevant log output

```console
The 'anki-mac-helper' derivation has version '26.08' but .dist-info/METADATA specifies version '0.1.1'.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
```

### Additional context

I didn't add the Darwin tag because the issue isn't inherently about Darwin.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/byjzdjpvrh042l85fmnvrd3c9hlqaygf-source`

### Notify maintainers

@euank | @JuneStepp | @oxij 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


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
GitHub: https://github.com/NixOS/nixpkgs/issues/561508
