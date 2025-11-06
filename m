From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gnome: Ordering Cycle
Date: Thu, 06 Nov 2025 23:33:56 +0000
Message-ID: <459304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459304
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Gnome doesn't start due to a systemd ordering cycle

### Steps to reproduce

On current staging-next ( b24205e0ee5978b9df5bbddcc6cc9518b3cc3edb ) https://github.com/NixOS/nixpkgs/pull/457894

And a GNOME based NixOS system

### Expected behaviour

Startup GDM / Graphical-Session

### Screenshots

_No response_

### Relevant log output

```console
187:Nov 06 17:22:02 fabian-desktop systemd[1778]: org.gnome.SettingsDaemon.Smartcard.target: Job gnome-initial-setup-first-login.service/start deleted to break ordering cycle starting with org.gnome.SettingsDaemon.Smartcard.target/verify-active
188:Nov 06 17:22:02 fabian-desktop systemd[1778]: org.gnome.SettingsDaemon.Smartcard.target: Found ordering cycle: gnome-session-initialized.target/start after gnome-session-manager.target/start after gnome-session-manager@gnome-login.service/start after gnome-session-pre.target/start after graphical-session-pre.target/start after gnome-initial-setup-first-login.service/start after gnome-session.target/verify-active after org.gnome.SettingsDaemon.Smartcard.target/verify-active - after gnome-session-initialized.target
189:Nov 06 17:22:02 fabian-desktop systemd[1778]: org.gnome.SettingsDaemon.Smartcard.target: Job org.gnome.Shell@wayland.service/start deleted to break ordering cycle starting with org.gnome.SettingsDaemon.Smartcard.target/verify-active
190:Nov 06 17:22:02 fabian-desktop systemd[1778]: org.gnome.SettingsDaemon.Smartcard.target: Found ordering cycle: gnome-session-initialized.target/start after org.gnome.Shell@wayland.service/start after gnome-session-manager.target/start after gnome-session-manager@gnome-login.service/start after gnome-session-pre.target/start after graphical-session-pre.target/start after gnome-initial-setup-first-login.service/start after gnome-session.target/verify-active after org.gnome.SettingsDaemon.Smartcard.target/verify-active - after gnome-session-initialized.target
191:Nov 06 17:22:02 fabian-desktop systemd[1778]: gnome-session.target: Job org.gnome.SettingsDaemon.Keyboard.target/verify-active deleted to break ordering cycle starting with gnome-session.target/verify-active
192:Nov 06 17:22:02 fabian-desktop systemd[1778]: gnome-session.target: Found ordering cycle: org.gnome.SettingsDaemon.Keyboard.target/verify-active after org.gnome.SettingsDaemon.Keyboard.service/start after gnome-session-initialized.target/start after org.gnome.Shell@wayland.service/start after gnome-session-manager.target/start after gnome-session-manager@gnome-login.service/start after gnome-session-pre.target/start after graphical-session-pre.target/start after gnome-initial-setup-first-login.service/start after gnome-session.target/verify-active - after org.gnome.SettingsDaemon.Keyboard.target
```

### Additional context

_No response_

### System metadata

Caveat: not the generation I attempted to boot into

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251104.f646317`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/xzaymmhb7wqmyxa0b2a4ribkbgx5gimk-source`
```

### Notify maintainers

@NixOS/gnome 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459304
