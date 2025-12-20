From: "zopsicle" <zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: renderdoc: derivation builds but does not install Python modules
Date: Sat, 20 Dec 2025 23:51:18 +0000
Message-ID: <472838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472838
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The derivation for RenderDoc builds the Python modules but does not install them. See the build logs:

https://cache.nixos.org/log/iqwfcrzmjmrkk42p030fckgm61k5iyg5-renderdoc-1.41.drv
```
[100%] Linking CXX shared library ../../../lib/renderdoc.so
[100%] Linking CXX shared library ../../../lib/qrenderdoc.so
```
It built the RenderDoc Python modules!
```
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/q0knnr1f4q5y2fg6iviqql5pjavp9wp2-renderdoc-1.41/share/doc/renderdoc/README
-- Installing: /nix/store/q0knnr1f4q5y2fg6iviqql5pjavp9wp2-renderdoc-1.41/share/doc/renderdoc/LICENSE.md
-- Installing: /nix/store/q0knnr1f4q5y2fg6iviqql5pjavp9wp2-renderdoc-1.41/lib/librenderdoc.so
-- Installing: /nix/store/q0knnr1f4q5y2fg6iviqql5pjavp9wp2-renderdoc-1.41/include/renderdoc_app.h
-- Installing: /nix/store/q0knnr1f4q5y2fg6iviqql5pjavp9wp2-renderdoc-1.41/share/vulkan/implicit_layer.d/renderdoc_capture.json
-- Installing: /nix/store/q0knnr1f4q5y2fg6iviqql5pjavp9wp2-renderdoc-1.41/bin/qrenderdoc
-- Installing: /nix/store/q0knnr1f4q5y2fg6iviqql5pjavp9wp2-renderdoc-1.41/share/icons/hicolor/scalable/mimetypes/application-x-renderdoc-capture.svg
-- Installing: /nix/store/q0knnr1f4q5y2fg6iviqql5pjavp9wp2-renderdoc-1.41/share/pixmaps/renderdoc-icon-16x16.xpm
-- Installing: /nix/store/q0knnr1f4q5y2fg6iviqql5pjavp9wp2-renderdoc-1.41/share/pixmaps/renderdoc-icon-32x32.xpm
-- Installing: /nix/store/q0knnr1f4q5y2fg6iviqql5pjavp9wp2-renderdoc-1.41/share/doc/renderdoc/magic
-- Installing: /nix/store/q0knnr1f4q5y2fg6iviqql5pjavp9wp2-renderdoc-1.41/share/menu/renderdoc
-- Installing: /nix/store/q0knnr1f4q5y2fg6iviqql5pjavp9wp2-renderdoc-1.41/share/applications/renderdoc.desktop
-- Installing: /nix/store/q0knnr1f4q5y2fg6iviqql5pjavp9wp2-renderdoc-1.41/share/thumbnailers/renderdoc.thumbnailer
-- Installing: /nix/store/q0knnr1f4q5y2fg6iviqql5pjavp9wp2-renderdoc-1.41/share/mime/packages/renderdoc-capture.xml
```
But then did not install them! (Note that `librenderdoc.so` is different; it is not a Python module.)

### Steps to reproduce
```
r@nixos:~/ > nix repl -f '<nixpkgs>'
nix-repl> :b renderdoc

This derivation produced the following outputs:
  dev -> /nix/store/22y66zsqrq2wygkxn5wbkqvkh30nrjiw-renderdoc-1.41-dev
  doc -> /nix/store/h3a19nnm2gw7d6h6ic9az9jc6fgragg9-renderdoc-1.41-doc
  out -> /nix/store/vyxlcyzapkvilv86px5cyj3aigh42jp5-renderdoc-1.41


$ tree /nix/store/22y66zsqrq2wygkxn5wbkqvkh30nrjiw-renderdoc-1.41-dev
/nix/store/22y66zsqrq2wygkxn5wbkqvkh30nrjiw-renderdoc-1.41-dev
├── include
│   └── renderdoc_app.h
└── nix-support
    └── propagated-build-inputs

3 directories, 2 files
$ tree /nix/store/h3a19nnm2gw7d6h6ic9az9jc6fgragg9-renderdoc-1.41-doc
/nix/store/h3a19nnm2gw7d6h6ic9az9jc6fgragg9-renderdoc-1.41-doc
└── share
    └── doc
        └── renderdoc
            ├── LICENSE.md
            ├── magic
            └── README

4 directories, 3 files
$ tree /nix/store/vyxlcyzapkvilv86px5cyj3aigh42jp5-renderdoc-1.41
/nix/store/vyxlcyzapkvilv86px5cyj3aigh42jp5-renderdoc-1.41
├── bin
│   ├── qrenderdoc
│   └── renderdoccmd
├── lib
│   └── librenderdoc.so
└── share
    ├── applications
    │   └── renderdoc.desktop
    ├── icons
    │   └── hicolor
    │       └── scalable
    │           └── mimetypes
    │               └── application-x-renderdoc-capture.svg
    ├── menu
    │   └── renderdoc
    ├── mime
    │   └── packages
    │       └── renderdoc-capture.xml
    ├── pixmaps
    │   ├── renderdoc-icon-16x16.xpm
    │   └── renderdoc-icon-32x32.xpm
    ├── thumbnailers
    │   └── renderdoc.thumbnailer
    └── vulkan
        └── implicit_layer.d
            └── renderdoc_capture.json

16 directories, 11 files
```
### Expected behaviour

RenderDoc Python modules are included in the derivation output, as they were built.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - host os: `Linux 6.12.61, NixOS, 25.11 (Xantusia), 25.11.1335.09eb77e94fa2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/j4hbw1ws742nmsfhbd9r22k1qgivk7hc-nixos-25.11/nixos`

### Notify maintainers

@pbsds @ShyAssassin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472838
