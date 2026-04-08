From: "ranidspace" <ranidspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: renderdoc: Unable to launch certain SDL2 applications
Date: Wed, 08 Apr 2026 03:47:44 +0000
Message-ID: <507785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507785
X-GitHub-Login: ranidspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

SDL 2 apps fail to open (Some open but fail if "Capture Child Processes" is enabled) an an error "Failed loading SDL3 library." prints to console.

### Steps to reproduce

1. run `qrenderdoc` in a terminal to observe console output
2. Set executable path to some sdl2 app, like `blender`
3. Enable "Capture Child Processes"
4. The program does not start, and `Failed loading SDL3 library.`

### Expected behaviour

SDL3 should be loaded as it's used to run SDL2 applications, and the program should run.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

If I add `sdl3` to the libPath in preFixup, this issue goes away, however SDL3 isn't needed in building renderdoc. It's only needed for loading other applications, so I'm unsure if this is a good solution.

```nix
(renderdoc.overrideAttrs {
  preFixup =
    let
      libPath = lib.makeLibraryPath [
        libglvnd
        vulkan-loader
        sdl3
      ];
    in
    ''
      wrapQtApp $out/bin/qrenderdoc \
        --set QT_QPA_PLATFORM "wayland;xcb" \
        --suffix LD_LIBRARY_PATH : "$out/lib:${libPath}"
      wrapProgram $out/bin/renderdoccmd \
        --suffix LD_LIBRARY_PATH : "$out/lib:${libPath}"
    '';
})
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11, NixOS, 26.05 (Yarara), 26.05.20260405.68d8aa3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gay80fqbpm2wakbsyd4in44gx0cwx3h5-source`

### Notify maintainers

@pbsds @ShyAssassin 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507785
