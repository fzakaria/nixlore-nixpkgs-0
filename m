From: "Faptimus420" <Faptimus420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode 1.144.0
Date: Sat, 07 Nov 2026 13:40:33 +0000
Message-ID: <584492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584492
X-GitHub-Login: Faptimus420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

1. Use a nixpkgs revision where `vscode` is at 1.144.0 (x86_64-linux)
2. `NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:NixOS/nixpkgs/c56a87d8e41ce69bd2af57eb35dcc117a9dfca33#vscode`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/nddxnzrjcnlyx5d414506qnq0da0xqb9-VSCode_1.144.0_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1793133762 of file "VSCode-linux-x64/bin/copilot-shim/copilot"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
rm: cannot remove 'resources/app/node_modules/@vscode/ripgrep/bin/rg': No such file or directory
```

### Additional context

The patch step in `pkgs/applications/editors/vscode/generic.nix` replaces the bundled
ripgrep with nixpkgs' `ripgrep`. It does this with `rm` + `ln -s` on the hardcoded path
`resources/app/node_modules/@vscode/ripgrep/bin/rg`. That path no longer exists in the
1.144.0 Linux tarball.

Upstream has been moving the bundled ripgrep. Since 1.122, the Windows build ships it under
a commit-hash-prefixed directory in `@vscode/ripgrep-universal`
(https://github.com/microsoft/vscode/issues/318691).

The new location in the 1.144.0 linux-x64 tarball, based on `tar tzf /nix/store/nddxnzrjcnlyx5d414506qnq0da0xqb9-VSCode_1.144.0_linux-x64.tar.gz | grep -E '(^|/)rg$'` is:

```
VSCode-linux-x64/resources/app/extensions/copilot/node_modules/@github/copilot/sdk/ripgrep/bin/linux-x64/rg
VSCode-linux-x64/resources/app/node_modules.asar.unpacked/@vscode/ripgrep-universal/bin/linux-x64/rg
VSCode-linux-x64/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-linux-x64/ripgrep/bin/linux-x64/rg
```

`useVSCodeRipgrep = true` does not work around this, because that branch runs `chmod +x`
on the same missing path.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.05 (Yarara), 26.05.20261029.6f06d20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/ydk30pf7qngrw0ws113m9p005p681rxy-source`

### Notify maintainers

@eadwu @bobby285271 @johnrtitor @JeffLabonte @wetrustinprize @oenu @yuannan

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584492
