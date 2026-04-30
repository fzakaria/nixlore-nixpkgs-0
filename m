From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop: polkit actions missing
Date: Thu, 30 Apr 2026 11:18:08 +0000
Message-ID: <515034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515034
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Signal Desktop uses polkit to authorize certain actions, like the creation of backups.  For that it executes `pkaction` to determine support / presence of polkit (https://github.com/signalapp/Signal-Desktop/blob/9c246150585a65b6c3be324e2c214cb4f62c6102/ts/util/os/promptOSAuthMain.main.ts#L132-L180) and `pkcheck` to actually get authorization (https://github.com/signalapp/Signal-Desktop/blob/9c246150585a65b6c3be324e2c214cb4f62c6102/ts/util/os/promptOSAuthMain.main.ts#L104-L116).

However, the required actions do not appear to be installed:
```
❯ pkaction --action-id org.signalapp.enable-backups
No action with action id org.signalapp.enable-backups
```

The `signal-desktop` package does not appear to contain a `/share/polkit-1/` directory, like other packages (e.g., `networkmanager-1.56.0` contains a file `/share/polkit-1/actions/org.freedesktop.NetworkManager.policy`).

### Steps to reproduce

In Signal Desktop itself the effect is that clicking the "Set up" button next to "Desktop backups" in "Settings > Backups > Other ways to back up" has no effect.

### Expected behaviour

Polkit action files are installed, and clicking the "Set up" button for "Desktop backups" does something.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0, NixOS, 26.05 (Yarara), 26.05.20260418.b12141e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/qmqfjcv57sha8g976zqycdkvairb461j-source`

### Notify maintainers

@eclairevoyant @iamanaws @marcin-serwin @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/515034
