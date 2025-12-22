From: "themg95" <themg95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixfmt-tree: fails to format outside of the nix store
Date: Mon, 22 Dec 2025 16:53:23 +0000
Message-ID: <473366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473366
X-GitHub-Login: themg95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

nixfmt-tree fails to format files outside of the nix store

### Steps to reproduce

Install nixfmt-tree (nix shell, flake.nix, configuration.nix, etc.)

Run `treefmt /insert/path/here` or just `treefmt`

**Outputs:**


For `treefmt /insert/path/here`

```
Error: failed to create walker: path /insert/path/here not inside the tree root /nix/store (relative path: ../../insert/path/here)
```

For `treefmt`

```
ERRO formatter | nixfmt: failed to apply with options '[]': exit status 1

nixfmt: relative/path/in/nix/store/here: openTempFileWithDefaultPermissions: permission denied (Read-only file system)
HasCallStack backtrace:
  collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
  toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
  throwIO, called at libraries/ghc-internal/src/GHC/Internal/Control/Exception/Base.hs:195:43 in ghc-internal:GHC.Internal.Control.Exception.Base
```

### Expected behaviour

It should format without error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"aarch64-linux"`
 - host os: `Linux 6.17.7, NixOS, 26.05 (Yarara), 26.05.20251127.43b1eef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/8jk3zlrj5v5d271g733qjndlh23kyx7k-source`

### Notify maintainers

@infinisil @jfly @0x4A6F @MattSturgeon @Sereja313 @dasJ @dyegoaurelio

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473366
