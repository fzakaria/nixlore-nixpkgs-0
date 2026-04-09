From: "glaeqen" <glaeqen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimUtils.buildVimPlugin: dontUnpack is broken
Date: Thu, 09 Apr 2026 23:19:31 +0000
Message-ID: <508465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508465
X-GitHub-Login: glaeqen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

disclaimer: sorry if this is a wrong bug report, functions from nixpkgs are neither modules nor packages but they are closer to packages so this is what I went with.

`vimUtils.buildVimPlugin` breaks (?) `mkDerivation` underneath by doing a `cp -r . $target` in `installPhase` when run with `dontUnpack`.

This is notably done by stylix when packaging its styling as a plugin to `vim` [here](https://github.com/nix-community/stylix/blob/d27951a6539951d87f75cf0a7cda8a3a24016019/modules/neovim/vim.nix#L23). This leads to copying a `env-vars` file from the build environment and making the output derivation depend on the whole stdenv and hooks dependencies adding around 400MBs to its size.

I'm not sure what should be done about it, maybe it is a user-error if `dontUnpack` is not supported. If so, it should at least yield a warning or a user should be forbidden to pass it in. Otherwise, it is breaking assumptions around `mkDerivation` and should just support `dontUnpack` flag. Or maybe I'm completely confused about this and it just works as intended.

Thanks for taking a look at this, cheers 👍🏻

### Steps to reproduce
```nix
{
  pkgs ? import <nixpkgs> { },
}:
pkgs.vimUtils.buildVimPlugin {
  name = "whatever";
  pname = "whatever";

  src = "whatever";
  dontUnpack = true;
}
```
```sh
nix-build file-above.nix
nix run nixpkgs#nix-tree -- ./result
# observe it is big
```
### Expected behaviour
```
# observe it is small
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
 - host os: `Linux 6.18.18, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

### Notify maintainers

This module is so old I don't even know how to look for someone responsible for it. @teto seemed the most active in the last years?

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
GitHub: https://github.com/NixOS/nixpkgs/issues/508465
