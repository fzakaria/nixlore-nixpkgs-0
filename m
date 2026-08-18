From: "ngaro" <ngaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox-GuestAdditions: Graphical NixOS installation fails
Date: Tue, 18 Aug 2026 15:02:55 +0000
Message-ID: <553961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553961
X-GitHub-Login: ngaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

If I try to install NixOS on a virtualbox vm using the graphical installer it fails at the end, I tried multiple settings. (default localization and keyboard / the one i really wanted, gnome / no windowmanager, allow/don't allow unfree, ....)

### Steps to reproduce

- Create a really default _(linux > other linux 64bit)_ vm on **vbox 7.1.18 or 7.2.14** _(I tried both)_ . Changes I made in the vm definition: Increased RAM to 8192MB RAM and HD to 32GB HD and **enabled EFI**. The host system is a x86_64 running the linux kernel 6.14 or 7.0 _(My host has both, so I tried both)_
- Boot from `nixos-graphical-26.05.7813.0dd31db7e6db-x86_64-linux.iso` _(This is the newest at the moment. I tried a couple of days ago with an older one, it had the same problem but i forgot which iso it was exactly)_
- Choose the LTS kernel in the boot menu
- Run the installer and take whatever options you want everywhere and take "Erase disk" when it wants to partition _(so the default partitioning is chosen for you)_
- The installation will fail

### Expected behaviour

The installation should work...

### Screenshots

_No response_

### Relevant log output
```console
# See https://termbin.com/y4gj for full logs, but the most important lines are probably the last ones:

building '/nix/store/m1wnqq5dmdwfw989yhbk4fl7i4mc0df8-VirtualBox-GuestAdditions-7.2.14-6.18.44.drv'
[31;1merror:[0m Cannot build '[35;1m/nix/store/m1wnqq5dmdwfw989yhbk4fl7i4mc0df8-VirtualBox-GuestAdditions-7.2.14-6.18.44.drv[0m'.
       Reason: [31;1mbuilder failed with exit code 2[0m.
       Output paths:
         [35;1m/nix/store/00f806j5rbrfcd34nwlg5pvb51yqd8f0-VirtualBox-GuestAdditions-7.2.14-6.18.44[0m
building '/nix/store/0gnk280pypi1rm39byymgahpqhcp4kmd-unit-ModemManager.service.drv'
[31;1merror:[0m Cannot build '[35;1m/nix/store/vr5scsyi9qzp6k6xxmy4xd5vgqbzp6dr-linux-6.18.44-modules.drv[0m'.
       Reason: [31;1m1 dependency failed[0m.
       Output paths:
         [35;1m/nix/store/zq606qw3l6mps8agi1wdyrls4hsq68nw-linux-6.18.44-modules[0m
[31;1merror:[0m Cannot build '[35;1m/nix/store/g5sylwnxbb6b5qqv60p7cla7dwjpmpji-mount.vboxsf.drv[0m'.
       Reason: [31;1m1 dependency failed[0m.
       Output paths:
         [35;1m/nix/store/i1i7dcmpgnmb1j3jwwb7gd6kv0nfh2g8-mount.vboxsf[0m
[31;1merror:[0m Cannot build '[35;1m/nix/store/hmclgycprsnz5w0fnk7lf48xz0v8x7p7-system-path.drv[0m'.
       Reason: [31;1m1 dependency failed[0m.
       Output paths:
         [35;1m/nix/store/f226w4mccbf7w0hzvg746yds78aqpg9f-system-path[0m
[31;1merror:[0m Cannot build '[35;1m/nix/store/rhwqy08a9a1vjijwxdxpalb9ylascp8c-unit-virtualbox.service.drv[0m'.
       Reason: [31;1m1 dependency failed[0m.
       Output paths:
         [35;1m/nix/store/2ryjhrz2bj8qzjnliq4ylli78pwjcvzw-unit-virtualbox.service[0m
[31;1merror:[0m Cannot build '[35;1m/nix/store/z0csgl3d0k30rkhllghmcgvvijwhl1wi-unit-virtualboxClientClipboard.service.drv[0m'.
       Reason: [31;1m1 dependency failed[0m.
       Output paths:
         [35;1m/nix/store/ga9z949a88phcfmvsilz4i9z22r7qxla-unit-virtualboxClientClipboard.service[0m
[31;1merror:[0m Cannot build '[35;1m/nix/store/clqrs2qxzszrgxprkiak5ww7sn137c96-nixos-system-nixos-26.05.7813.0dd31db7e6db.drv[0m'.
       Reason: [31;1m1 dependency failed[0m.
       Output paths:
         [35;1m/nix/store/nzcpmfh3mzgisybqxqa4zr8vip7nr1ii-nixos-system-nixos-26.05.7813.0dd31db7e6db[0m

2026-08-18 - 14:03:47 [6]: void Calamares::ViewManager::onInstallationFailed(const QString&, const QString&)
2026-08-18 - 14:03:47 [6]:     Calamares will quit when the dialog closes. 
2026-08-18 - 14:03:47 [2]: void Config::doNotify(bool, bool)
2026-08-18 - 14:03:47 [2]:     WARNING: Could not get dbus interface for notifications at end of installation. QDBusError("org.freedesktop.DBus.Error.ServiceUnknown", "The name org.freedesktop.Notifications was not provided by any .service files") 
2026-08-18 - 14:03:47 [6]: void {anonymous}::PowerManagementInterface::uninhibitSleep()
2026-08-18 - 14:03:47 [6]:     Sleep was never inhibited.
```
### Additional context

_No response_

### System metadata

#Below is not copy-paste but typed, there might be typos in the last line, see the screenshot to make sure it's correct

https://github.com/user-attachments/assets/3f8ca2e4-d560-48f0-902e-0a2cbc76bd7a

- system: `"x86_64-linux"`
- host os: `Linux 6.18.44, NixOS 26.05 (Yarara)`, 26.05.7813.0dd31db7e6db
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.8`
- channels(root): `"nixos-26.05-7813.0dd31db7e6db"`
- nixpkgs: `/nix/store/bzbqlx1yi62sgxrgwzazzggdwlm54170-nixos-26.05.7813.0dd31db7e6db/nixos`

### Notify maintainers

@FriedrichAltheide

It could be that I should sent this to someone else...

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
GitHub: https://github.com/NixOS/nixpkgs/issues/553961
