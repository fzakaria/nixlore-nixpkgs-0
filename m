From: "tobias-kuendig" <tobias-kuendig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gradia: 1.7.1 fails to launch: Namespace GtkSource not available
Date: Thu, 24 Jul 2025 16:28:17 +0000
Message-ID: <428106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428106
X-GitHub-Login: tobias-kuendig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Running `gradia` immediately crashes.
```python
Traceback (most recent call last):
  File "/nix/store/1i0q3ck4nhgyxzcaay88dxz08i83fmfz-gradia-1.7.1/bin/.gradia-wrapped", line 56, in <module>
    from gradia import main
  File "/nix/store/1i0q3ck4nhgyxzcaay88dxz08i83fmfz-gradia-1.7.1/share/gradia/gradia/main.py", line 29, in <module>
    from gradia.ui.window import GradiaMainWindow
  File "/nix/store/1i0q3ck4nhgyxzcaay88dxz08i83fmfz-gradia-1.7.1/share/gradia/gradia/ui/window.py", line 34, in <module>
    from gradia.ui.image_loaders import ImportManager
  File "/nix/store/1i0q3ck4nhgyxzcaay88dxz08i83fmfz-gradia-1.7.1/share/gradia/gradia/ui/image_loaders.py", line 24, in <module>
    from gradia.ui.image_creation.source_image_generator import SourceImageGeneratorWindow
  File "/nix/store/1i0q3ck4nhgyxzcaay88dxz08i83fmfz-gradia-1.7.1/share/gradia/gradia/ui/image_creation/source_image_generator.py", line 19, in <module>
    gi.require_version("GtkSource", "5")
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/xsn98vs0pb475ryid7hj7iwzqd4vf03m-python3.13-pygobject-3.50.0/lib/python3.13/site-packages/gi/__init__.py", line 122, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace GtkSource not available
```
### Steps to reproduce

Run `gradia` in a terminal

### Expected behaviour

Application launches

### Additional context
Introduced in #426869
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.12, NixOS, 25.05 (Warbler), 25.05.20250721.92c2e04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/fsfmxh9ls5a0p78ixchmi32axb8gsll6-source`

### Notify maintainers

@Cameo007 @Henry-Hiles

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428106
