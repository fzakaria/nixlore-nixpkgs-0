From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm: TimedLogin AccessDenied
Date: Sat, 12 Sep 2026 16:39:05 +0000
Message-ID: <562638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562638
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The `autoLogin.delay = 10` option shows the GDM UI, expands the progress bar for 10 seconds and than does nothing. A manual login and a autologin without delay works for the user.

### Steps to reproduce

Directly goes to the desktop without showing the GDM UI:
```
services.displayManager.defaultSession = "gnome";
services.displayManager.gdm.enable = true;
services.displayManager.autoLogin.user = "example";
```
Shows the GDM UI, the delay progress bar and than does nothing:
```
services.displayManager.defaultSession = "gnome";
services.displayManager.gdm.enable = true;
services.displayManager.autoLogin.user = "example";
services.displayManager.gdm.autoLogin.delay = 10;
```
### Expected behaviour

The `autoLogin.delay = 10` option should show the GDM UI, wait for 10 seconds and than autologin the user configured in the `autoLogin.user` option. This works in NixOS `25.11` and earlier...

### Screenshots

_No response_

### Relevant log output
```console
.gnome-shell-wr[2370]: Exception in callback for signal: release: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.AccessDenied: Autologin not permitted for user example

 Stack trace:
   _startTimedLogin/tasks<@resource:///org/gnome/shell/gdm/loginDialog.js:1425:31
   run@resource:///org/gnome/shell/gdm/batch.js:63:33
   runTask@resource:///org/gnome/shell/gdm/batch.js:133:51
   process@resource:///org/gnome/shell/gdm/batch.js:190:27
   nextTask@resource:///org/gnome/shell/gdm/batch.js:150:14
   process/signalId<@resource:///org/gnome/shell/gdm/batch.js:197:22
   _callHandlers@resource:///org/gnome/gjs/modules/core/_signals.js:130:42
   _emit@resource:///org/gnome/gjs/modules/core/_signals.js:119:10
   release@resource:///org/gnome/shell/gdm/batch.js:97:18
   showTimedLoginIndicator/this._timedLoginTimeoutId<@resource:///org/gnome/shell/gdm/loginDialog.js:147:26
   @resource:///org/gnome/shell/ui/init.js:20:20
```
### Additional context

https://bugzilla.redhat.com/show_bug.cgi?id=2512697 reports the same behavior

### System metadata

`nix-shell -p nix-info --run "nix-info -m"`
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.18.50, NixOS, 26.05 (Yarara), 26.05.20260911.21a67dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/i2wrp0fbhvysy6bcanmwn6smd3jw938f-source`
```
### Notify maintainers

@bobby285271 @jtojnar @nekowinston @theCapypara @thunze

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
GitHub: https://github.com/NixOS/nixpkgs/issues/562638
