From: "dimbtp" <dimbtp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim: wrapper.nix doesn't check `share/applications` folder before handling
Date: Tue, 21 Apr 2026 11:02:36 +0000
Message-ID: <512052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512052
X-GitHub-Login: dimbtp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I make a local neovim that remove `share/applications` folder, when I tried `NixVim` which does `wrappedNeovim = pkgs.wrapNeovimUnstable package neovimConfig;` (package is customized neovim package) and it errors as it doesn't check target folder/file existance first.
https://github.com/NixOS/nixpkgs/blob/b12141ef619e0a9c1c84dc8c684040326f27cdcc/pkgs/applications/editors/neovim/wrapper.nix#L280-L285

### Steps to reproduce

1. generate custom neovim package based on `neovim-unwrapped` that remove `$out/share/aplications`
2. call `pkgs.wrapNeovimUnstable custom-neovim {}` and it fails to build.

### Expected behaviour

It should check whether `applications` folder and target desktop entry file exist before working.

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/r8fmxmggzn40kvqibn6pcgdrhrcvkrni-neovim-0.12.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/b5fqgypa6qslg8csc2y9470f0xlb15rz-neovim-0.12.1
       Last 7 log lines:
       > structuredAttrs is enabled
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > rm: cannot remove '/nix/store/b5fqgypa6qslg8csc2y9470f0xlb15rz-neovim-0.12.1/share/applications/nvim.desktop': No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0, NixOS, 26.05 (Yarara), 26.05.20260414.4bd9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/0d1kf07ph2ply64i1y247f9q2an9cw00-source`

### Notify maintainers

@GaetanLepage @PerchunPak @khaneliman @mrcjkb 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/512052
