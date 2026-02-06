From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.displayManager.ly: shell authentication not working and wrong nixbld users shown
Date: Fri, 06 Feb 2026 20:46:45 +0000
Message-ID: <487747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487747
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When `services.displayManager.ly.enable = true`, the Ly display manager is correctly enabled, but it shows all `nixbld` users despite they are `nologin` user types. They should not be shown as the other `nologin` users (look at `/etc/passwd` for a list of them).

Furthermore, on Ly, when `shell` is selected, and we try to authenticate by the user, there is only a blinking cursor, probably because on NixOS the default value of getting the shell has not been correctly linked.

In addition, if I press F5 or F6 to change brightness, the machine freezes (I'm testing on QEMU Virt-Manager).

### Steps to reproduce

Set `services.displayManager.ly.enable = true`, rebuild the configuration, reboot, and try to look the different user accounts you can select for login and you will see `nixbld` users.

Furthermore, about `shell` authentication, just select it as environment for login, and then try to authenticate to it by your user.

For brightness freeze, just press F5 or F6 at login time.

### Expected behaviour

`nixbld` users should not appear on Ly username list at login since they are `nologin` user accounts (like already happens with other `nologin` users); `shell` environment must work instead of hanging, it must invoke the correct command Nix path to invoke the tty.

Fix F5 and F6 freeze.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

https://github.com/user-attachments/assets/34e0adee-84fe-41e6-b4a9-029ab83d6186

### Notify maintainers

@Vonfry

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487747
