From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aks-mcp-server: invalid meta.mainProgram
Date: Thu, 29 Jan 2026 18:45:30 +0000
Message-ID: <485105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485105
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The lib.getExe function [aks-mcp-server](https://search.nixos.org/packages?channel=unstable&type=packages&show=aks-mcp-server) package returns invalid binary name.

It gives incorrect `aks-mcp-server` instead of the correct `aks-mcp`.

https://github.com/Azure/aks-mcp/blob/12eec3c576c45df8c1ba547dd73dae65878e412b/Makefile#L9

### Steps to reproduce
```console
$ nix eval --raw nixpkgs#aks-mcp-server.meta.mainProgram
aks-mcp-server
$
$ nix eval --impure --raw --expr 'with import <nixpkgs> {}; lib.getExe aks-mcp-server'
/nix/store/n42kjxv02mn74pqggj3mwrnwqcjik83n-aks-mcp-server-0.0.12/bin/aks-mcp-server
$
$ $(nix eval --raw nixpkgs#aks-mcp-server.outPath)/bin/aks-mcp --version
aks-mcp version 0.0.12
Git commit: v0.0.12
Git tree state: clean
Go version: go1.25.5
Platform: darwin/arm64
```
### Expected behaviour

The lib.getExe function [aks-mcp-server](https://search.nixos.org/packages?channel=unstable&type=packages&show=aks-mcp-server) package returns valid binary name.

### Screenshots

See https://github.com/Azure/aks-mcp/blob/12eec3c576c45df8c1ba547dd73dae65878e412b/Makefile#L9 line.

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```console
$ nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/19n52d86cl95nj8jp5rgrh36sl762fba-source`
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/485105
