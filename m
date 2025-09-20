From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: `nix store optimise` breaks wine
Date: Sat, 20 Sep 2025 06:27:02 +0000
Message-ID: <444543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444543
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Some background knowledge about wine:

Wine is a compatibility layer for Windows APIs, it contains reimplementations of many Windows DLLs. Some of these DLLs need to load libraries on the unix host side (e.g. wine uses gstreamer to decode videos, so it needs to load host libgst.so). You can't call dlopen from a Windows DLL (well technically maybe, I won't get into it here), so those DLLs have accompanying "unixlib"s, which are ELF shared objects that are loaded by wine alongside their corresponding DLLs.

Some DLLs are "placeholder"s that are purely there so wine will load their accompanying unixlibs when they are loaded. (You can think functions in the unixlib will be made available via handles to the DLL, reality is more complex than that). These DLLs are identical, despite having unixlibs that are _not_. Wine also considers DLLs with the same underlying inode number indistinguishable.

(that's should be enough about wine).

`nix store optimise`, a widely used feature of the nix package manager, replaces identical files in the nix store with hardlinks to the same underlying file. 

I hope you can see the problem here.

There are two placeholder DLLs, let's call them:

`winealsa.dll` and `winepulse.dll`

These files have the identical content, as they are placeholders. They each have their accompanying unixlibs:

`winealsa.so` and `winepulse.so`.

They are _NOT_ identical. 

Application asks wine to load `winepulse.dll`, wine loads it, along with its unixlib `winepulse.so`. Later application tries to load `winealsa.dll`, but it was replaced by nix with a hardlink to the same file as `winepulse.dll`, wine looks at that and thinks this dll has already been loaded, and returns a handle to `winepulse.dll`. The application thus tries to use `winepulse.dll` as if it was `winealsa.dll`, and therefore kaboom.

### Steps to reproduce

1. install wine from nix.
2. run `nix store optimise`.
3. run [Inquisitor](https://store.steampowered.com/app/241620/Inquisitor/)
4. game hangs with a black screen.

(other application might be used to reproduce this too. i think as long as it uses `winmm.dll`.)

### Expected behaviour

Game starts

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7-zen1, NixOS, 25.11 (Xantusia), 25.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.0pre20250421_e8104f2`
 - channels(root): `"nixos"`
 - channels(shui): `"nixgl, nixpkgs"`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/444543
