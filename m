From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive: cannot combine override and withPackages
Date: Fri, 09 Oct 2026 22:11:55 +0000
Message-ID: <572268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572268
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

as a stopgap for #569745, I expected the following to work: `(pkgs.texlive.override { python3 = pkgs.python313; python3Packages = pkgs.python313Packages; }).withPackages (p: [ p.minted ])`. It does not.

I eventually determined that this was because in texlive/default.nix the package takes an argument `texlive` and uses `texlive.pkgs` in order to generate the available package list. Sure enough, the following works: `let texlive2 = pkgs.texlive.override { python3 = pkgs.python313; python3Packages = pkgs.python313Packages; texlive = texlive2; }; in texlive2.withPackages (p: [ p.minted ])`.

This is super unintuitive. If this pattern is supposed to be supported, can we make the first one work, and if not, can we make it fail more loudly?

### Steps to reproduce

`nix-instantiate --eval --expr 'let pkgs = import <nixpkgs> {}; texlive2 = pkgs.texlive.override { python3 = pkgs.python313; python3Packages = pkgs.python313Packages; }; texlive3 = texlive2.withPackages (p: [ p.minted ]); minted2 = (builtins.elemAt (builtins.filter (p: p.pname == "minted" && p.tlOutputName == "out") texlive3.includedTeXPackages) 0); in builtins.elem pkgs.python313 minted2.buildInputs'`

`false`

### Expected behaviour

`true`

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.7, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux, mips-linux, mipsel-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/audrey/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/audrey/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/audrey/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/audrey/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cmjj2ss5jschdlmd9x0dgsdb9frrjgzp-lix-2.95.2/share`
 - nixpkgs: `/nix/store/sm9b84y06mqgz74mlvsy466yydbz7q8k-nixpkgs-src-patched`

### Notify maintainers

@veprbl @xworld21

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
GitHub: https://github.com/NixOS/nixpkgs/issues/572268
