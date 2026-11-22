From: "edwardhorsey" <edwardhorsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: opencode-desktop 1.19.3
Date: Sun, 22 Nov 2026 22:09:04 +0000
Message-ID: <591882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591882
X-GitHub-Login: edwardhorsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

1. Use nixpkgs from nixos-26.05 at revision:
   94c3211b0ee8ba969a3f12eb4aff8ba0f72971dd
2. Include the unmodified package in the NixOS configuration:
   ```
   environment.systemPackages = with pkgs; [
     opencode-desktop
   ];
   ```
3. Attempt to rebuild:
   `sudo nixos-rebuild switch --flake .#myhost`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building the system configuration...
error:
       … while evaluating derivation 'nixos-system-t14-26.05.20261121.94c3211'
       … while evaluating the option `environment.etc.dbus-1.source':
       error: Refusing to evaluate package 'electron-42.11.18' in /nix/store/0j3mwnl5n7xfl45ar8nn4z08iq5l34qq-source/pkgs/development/tools/electron/binary/generic.nix:50 because it is marked as insecure
       Known issues:
        - Electron version 42.11.18 is EOL
```

### Additional context

Hydra isn't building version 1.19.3

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.4, NixOS, 26.05 (Yarara), 26.05.20261113.f1e5c35`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/cjndb9il5365hpqnn5k8gxp4w02xybsw-source`

### Notify maintainers

@xiaoxiangmoe 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/591882
