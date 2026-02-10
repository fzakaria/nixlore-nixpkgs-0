From: "Sergash" <Sergash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: throne: no start tun mode
Date: Tue, 10 Feb 2026 19:39:32 +0000
Message-ID: <489183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489183
X-GitHub-Login: Sergash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When trying to start tunMode, the following error window is displayed:
```
Due to the read-only property of Nix store, we cannot set suid for throne-core. If you are using NixOS, please set the `programs.throne.tunMode.enable` option to elevate privileges.
```
Tried in stable 25.11 and unstable.

### Steps to reproduce

In configuration.nix:
```
environment.systemPackages = with pkgs; [
    throne
    ...
];
...
programs.throne.tunMode.enable = true;
```
When starting the program in the logs:
```
Cannot invoke method IsPrivileged, core is not running
[Error] Core: LibcoreService error: protorpc.Client.callMethod: DialTCP fail, method LibcoreService.IsPrivileged ,host: 127.0.0.1:39149
sing-box: v1.12.14
Core listening at 127.0.0.1:39149
```
The proxy works correctly, but when I try to enable the tun mode, an error window appears:
```
Due to the read-only property of Nix store, we cannot set suid for throne-core. If you are using NixOS, please set `programs.throne.tunMode.enable` option to elevate privileges.
```
### Expected behaviour

A proxy for the entire system must be enabled via tunMode

### Screenshots

https://github.com/user-attachments/assets/69a20fdf-1ff3-4f2d-8f1c-92f8fb38c095

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 25.11 (Xantusia), 25.11.5672.2db38e08fdad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/qhnx0ph0knnlm539k1kss10l7q1n9vbz-nixos-25.11/nixos`
```
### Notify maintainers

@TomaSajt @Aleksanaa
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
GitHub: https://github.com/NixOS/nixpkgs/issues/489183
