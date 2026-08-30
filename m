From: "mastermach50" <mastermach50@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cosmic-greeterr: `XDG_SESSION_TYPE` set to `tty` if using autologin
Date: Sun, 30 Aug 2026 05:41:29 +0000
Message-ID: <557915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557915
X-GitHub-Login: mastermach50
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`XDG_SESSION_TYPE` is set to `tty` instead of `wayland` if `cosmic-greeter` is enabled and autologin is enabled.

Non issue cases (`XDG_SESSION_TYPE` properly set to `wayland`):
- `cosmic-greeter` enabled, but not using autologin
- `gdm` enabled and using autologin.

### Steps to reproduce

Use the following nixos config

```nix
  services.desktopManager.cosmic.enable = true;
  services.displayManager.cosmic-greeter.enable = true;
  # services.displayManager.gdm.enable = true;
  services.displayManager.autoLogin = {
    enable = true;
    user = "mathew";
  };

```

### Expected behaviour

`XDG_SESSION_TYPE` set to `wayland` after autologin.

An issue with this not being set to `wayland` is that zen-browser fails to properly use the system prompt for screensharing.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.1, NixOS, 26.11 (Zokor), 26.11.20260828.83199d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/mfaj27iam74lx445ppslfjnb0nsz7ww8-source`

### Notify maintainers


@thefossguy 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557915
