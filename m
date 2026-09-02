From: "J0schu" <J0schu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Package.qtile: fails during pytestCheckPhase
Date: Wed, 02 Sep 2026 12:49:38 +0000
Message-ID: <559128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559128
X-GitHub-Login: J0schu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When enabling `services.xserver.windowManager.qtile` the build fails during `pytestCheckPhase` due to a test failure in `test/shell_scripts/test_repl_server.py`.

### Steps to reproduce

1. Enable: `services.xserver.windowManager.qtile`
2. Rebuild or run: `nix build .#nixosConfigurations.$(hostname).config.services.xserver.windowManager.qtile.package`

### Expected behaviour

The build should run without failures.

### Screenshots

https://github.com/user-attachments/assets/7bf9e863-8ca4-4caa-bb6c-88fc581ab9af

### Relevant log output
```console

```
### Additional context

config snippet:
```nix
services.xserver.windowManager.qtile = {
    enable = true;
    extraPackages =
      python3Packages: with python3Packages; [
        qtile-extras
      ];
};
```
Running `nix-build '<nixpkgs>' -A python3Packages.qtile` works as expected without  failure.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.43, NixOS, 26.05 (Yarara), 26.05.20260809.fcb8fcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/3q3nxq654mkwc8gdis90hm8y3ns17rdh-source`

### Notify maintainers

@arjan-s @Sigmanificient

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
GitHub: https://github.com/NixOS/nixpkgs/issues/559128
