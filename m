From: "bricked-dev" <bricked-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghostty: segmentation fault on nixos-unstable
Date: Mon, 09 Nov 2026 20:30:05 +0000
Message-ID: <585676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585676
X-GitHub-Login: bricked-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Ghostty builds since https://github.com/NixOS/nixpkgs/commit/f525163bc0bef271b1a1500372f9133623356fba segfault when run. This includes the [latest `nixos-unstable` release](https://releases.nixos.org/nixos/unstable/nixos-26.11pre1113206.f4a03c008967). Builds prior to this commit are unaffected.

### Steps to reproduce

```sh
nix shell github:nixos/nixpkgs/f525163bc0bef271b1a1500372f9133623356fba#ghostty
ghostty
```

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/f525163bc0bef271b1a1500372f9133623356fba";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.ghostty;
    };
}
```

### Expected behaviour

Ghostty should not segfault, as was the case in prior builds.

### Screenshots

_No response_

### Relevant log output

```console
> ghostty
info: ghostty version=1.4.0
info: ghostty build optimize=fast
info: runtime=.gtk
info: font_backend=.fontconfig_freetype
info: dependency harfbuzz=14.5.1
info: dependency fontconfig=21803
info: renderer=renderer.generic.Renderer(renderer.OpenGL)
info: libxev default backend=io_uring
info(os_locale): setlocale from env result=en_US.UTF-8
info(gtk): GTK version build=4.24.0 runtime=4.24.0
info(gtk): libadwaita version build=1.10.0 runtime=1.10.0
info: reading configuration file path=/home/bricked/.config/ghostty/config
info(config): default shell source=env value=/run/current-system/sw/bin/dash
warning(gtk_ghostty_application): setting GDK_DEBUG=
warning(gtk_ghostty_application): setting GDK_DISABLE=vulkan
Segmentation fault         (core dumped) ghostty
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.11 (Zokor), 26.11.20260916.b1b8759`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/0pci4p12dvimf6d7p4674ykvcjwsaq6a-source`

### Notify maintainers

@jcollie @pluiedev @getchoo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/585676
