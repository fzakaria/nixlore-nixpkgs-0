From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscod(e,ium): needs wrapped with `coreutils`, `gnugrep`
Date: Mon, 22 Sep 2025 16:41:51 +0000
Message-ID: <445269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445269
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

https://github.com/NixOS/nixpkgs/blob/8be1ecce7b8cb0981c4ad274cb5e7bd29a77ce38/pkgs/applications/editors/vscode/generic.nix#L316 doesn't wrap with the above packages, so `grep`, `id`, `tr`, `dirname`, `realpath` are not guaranteed to be on path for the `.code-wrapped`/`.codium-wrapped` per the following script.

https://github.com/microsoft/vscode/blob/578dfaecba80127b7e975659bc7b3f1992639768/resources/linux/bin/code.sh


### Steps to reproduce

`x=$(which codium); unset PATH; $x`

### Expected behaviour

wrapped

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/b25ls7kxcd1vc9dgh1629r53vnndv5fm-vscodium-1.104.16282/bin/.codium-wrapped: line 16: grep: command not found
/nix/store/b25ls7kxcd1vc9dgh1629r53vnndv5fm-vscodium-1.104.16282/bin/.codium-wrapped: line 32: id: command not found
/nix/store/b25ls7kxcd1vc9dgh1629r53vnndv5fm-vscodium-1.104.16282/bin/.codium-wrapped: line 49: dirname: command not found
```

### Additional context

_No response_

### System metadata

x86_64-linux

### Notify maintainers

@eadwu @Synthetica9 @bobby285271 @johnrtitor @JeffLabonte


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
GitHub: https://github.com/NixOS/nixpkgs/issues/445269
