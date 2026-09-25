From: "Kaukov" <Kaukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sqlit-tui: dependency paramiko v4.0.0 onwards breaks SSH tunneling support
Date: Fri, 25 Sep 2026 08:31:29 +0000
Message-ID: <566760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566760
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`sqlit-tui` uses the package `sshtunnel` to create SSH tunnels for tunneled connections alongside `paramiko`.

However, `paramiko` v5.0.0 (available in unstable) doesn't have DDSKey support so SSH tunnels can no longer be created. The TUI itself presents an error and requires `paramiko` < 4.0.0 to be installed.

Is there a way to pin the `paramiko` dependency explicitly for `sqlit-tui` only? If not, then this package is partially broken and will remain broken. The `sqlit` stance is to use compatible versions only (https://github.com/Maxteabag/sqlit/pull/217/changes).

The currently declared package is partially broken on both stable and unstable due to this.

### Steps to reproduce

- Install `sqlit-tui` or run it in a shell
- Start creating a new remote connection and go to the SSH tab
- A message will be displayed at the bottom saying you need `paramiko<4`
- No SSH tunnel can be created from inside the TUI

### Expected behaviour

- Install `sqlit-tui` or run it in a shell
- Start creating a new remote connection and go to the SSH tab
- Successfully input credentials and establish the SSH tunnel

### Screenshots

https://github.com/user-attachments/assets/e820bde3-b6ab-44e0-8469-3d25b862bb85

### Relevant log output
```console

```
### Additional context

After discussing it here, an overlay temporarily fixes this per-machine, but a more general solution is available by refactoring the package itself in order to provide versioned packages (like `ffmpeg`) so that `sqlit-tui` can depend on the v3 of `paramiko`, while the general package will use the latest version available. I've taken an interest in experimenting with it and if successful, I'll apply as maintainer and open a PR with the refactor.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.7, NixOS, 26.11 (Zokor), 26.11.20260922.6774f7b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/zc9xvdvz642n6q20m04ixm30s98m6281-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/566760
