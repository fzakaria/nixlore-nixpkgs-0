From: "calliecameron" <calliecameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.dolphin: no mainProgram defined
Date: Mon, 20 Apr 2026 17:13:36 +0000
Message-ID: <511801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511801
X-GitHub-Login: calliecameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Dolphin doesn't have `meta.mainProgram` defined, and prints a warning when used with `getExe`.

### Steps to reproduce
```shell
$ nix-instantiate --eval --expr 'let pkgs = import <nixpkgs> {}; in pkgs.lib.getExe pkgs.kdePackages.dolphin'
evaluation warning: getExe: Package "dolphin-25.08.3" does not have the meta.mainProgram
attribute. We'll assume that the main program has the same name for now, but this behavior is
deprecated, because it leads to surprising errors when the assumption does not hold. If the
package has a main program, please set `meta.mainProgram` in its definition to make this
warning go away. Otherwise, if the package does not have a main program, or if you don't
control its definition, use getExe' to specify the name to the program, such as lib.getExe'
foo "bar".
"/nix/store/bwph6xbrlj33sjnni3n9ixdndf467v34-dolphin-25.08.3/bin/dolphin"
```
### Expected behaviour

No warning.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Same bug on master.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-110-generic, Linux Mint, 22.1 (Xia), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs-25.11"`
 - nixpkgs: `/nix/store/9a058qd7hp4sgspwpd7k35ik0z8cijf6-nixpkgs-25.11/nixpkgs`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/511801
