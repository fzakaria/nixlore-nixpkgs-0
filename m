From: "jerome-benoit" <jerome-benoit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: evaluates glibc-nolibgcc on aarch64-darwin via buildEnv
Date: Sun, 12 Apr 2026 12:07:05 +0000
Message-ID: <509248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509248
X-GitHub-Login: jerome-benoit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`pkgs.vscode` (v1.115.0) has a transitive dependency that causes `glibc-nolibgcc-2.42-51` to be evaluated on `aarch64-darwin`, which fails with `Refusing to evaluate package`.

This surfaces when `vscode` is included in a `pkgs.buildEnv` (e.g. home-manager's `targets/darwin/fonts.nix` runs `buildEnv { paths = config.home.packages; pathsToLink = ["/share/fonts"]; }` over all packages).

Introduced between nixpkgs revs `9d29d5f667d7467f98efc31881e824fa586c927e` and `13043924aaa7375ce482ebe2494338e058282925`.

### Steps to reproduce

```bash
nix eval --impure --expr '
  let pkgs = import (builtins.getFlake "github:nixos/nixpkgs/13043924aaa7375ce482ebe2494338e058282925") { system = "aarch64-darwin"; config.allowUnfree = true; };
  in (pkgs.buildEnv { name = "test"; paths = [pkgs.vscode]; pathsToLink = ["/share/fonts"]; }).outPath
'
```

### Expected behaviour

`pkgs.vscode` should be evaluable in a `buildEnv` on `aarch64-darwin` without pulling in Linux-only dependencies.

### Relevant log output

```console
error: Refusing to evaluate package 'glibc-nolibgcc-2.42-51' because it is not available on the requested hostPlatform:
  hostPlatform.system = "aarch64-darwin"
  package.meta.platforms = [ "aarch64-linux" "x86_64-linux" ... ]
```

### Additional context

Works on rev `9d29d5f667d7467f98efc31881e824fa586c927e`, fails on `13043924aaa7375ce482ebe2494338e058282925`.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.33.1+2`
 - nixpkgs: `/nix/store/wmxxiargs3lsjcfh7w01vi5pq7zmh658-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@eadwu @Synthetica9 @bobby285271 @johnrtitor @JeffLabonte @wetrustinprize
@NixOS/darwin-core

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509248
