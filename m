From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-1.107.1: Operation not permitted
Date: Sun, 04 Jan 2026 12:30:25 +0000
Message-ID: <476838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476838
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

```console
$ nix flake update && sudo nix run github:lnl7/nix-darwin -- switch --flake ~/github/sheeeng/nix --print-build-logs 2>&1 | nix run nixpkgs#nix-output-monitor
...
vscode> mkdir: cannot create directory '/nix/store/7pa36z9r9k7jxx1arh8xhyvxx12zcjpr-vscode-1.107.1/Applications/Visual Studio Code.app': Operation not permitted
error: Cannot build '/nix/store/cfmxa8scp7jdkakn2s50p62dc7qcwm66-vscode-1.107.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7pa36z9r9k7jxx1arh8xhyvxx12zcjpr-vscode-1.107.1
       Last 9 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/219d5lpizb0bgj8f4gywxk4hslczksly-VSCode_1.107.1_darwin-arm64.zip
       > source root is Visual Studio Code.app
       > setting SOURCE_DATE_EPOCH to timestamp 1765983317 of file "Visual
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > mkdir: cannot create directory '/nix/store/7pa36z9r9k7jxx1arh8xhyvxx12zcjpr-vscode-1.107.1/Applications/Visual Studio Code.app': Operation not permitted
       For full logs, run:
         nix log /nix/store/cfmxa8scp7jdkakn2s50p62dc7qcwm66-vscode-1.107.1.drv
$
$ nix log /nix/store/cfmxa8scp7jdkakn2s50p62dc7qcwm66-vscode-1.107.1.drv
warning: unknown setting 'eval-cores'
warning: unknown setting 'lazy-trees'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/219d5lpizb0bgj8f4gywxk4hslczksly-VSCode_1.107.1_darwin-arm64.zip
source root is Visual Studio Code.app
setting SOURCE_DATE_EPOCH to timestamp 1765983317 of file "Visual
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
mkdir: cannot create directory '/nix/store/7pa36z9r9k7jxx1arh8xhyvxx12zcjpr-vscode-1.107.1/Applications/Visual Studio Code.app': Operation not permitted
$
```



### Steps to reproduce

- Checkout https://github.com/sheeeng/nix.
- Run `sudo nix run github:lnl7/nix-darwin -- switch --flake ~/github/sheeeng/nix --print-build-logs 2>&1 | nix run nixpkgs#nix-output-monitor`

### Expected behaviour

Installation should work.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```console
$ nix-shell --packages nix-info --run "nix-info --markdown"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/ri19g370fjy8qwsfvg0fh7p6ziqmda4l-source
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476838
