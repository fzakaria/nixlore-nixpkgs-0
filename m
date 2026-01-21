From: "BlueNebulaDev" <BlueNebulaDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tuned: profiles in ppd.conf are listed in the wrong order (different from power-profiles-daemon's) which causes KDE's plasma-powerdevil to misbehave
Date: Wed, 21 Jan 2026 15:49:53 +0000
Message-ID: <482325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482325
X-GitHub-Login: BlueNebulaDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

KDE's systray icon which lets you switch power profile (part of plasma-powerdevil) expects PPD to list its three profiles in the order [power-saver, balanced, performance].

However, TuneD's PPD interface lists them in the order [balanced, performance, power-saver]. You can verify this by running:
```bash
dbus-send --system --print-reply --dest=net.hadess.PowerProfiles /net/hadess/PowerProfiles org.freedesktop.DBus.Properties.Get string:net.hadess.PowerProfiles string:Profiles
```
This happens because they're listed in the wrong order in `/etc/tuned/ppd.conf`:
```
[battery]
balanced=balanced-battery

[main]
battery_detection=true
default=balanced

[profiles]
balanced=balanced
performance=throughput-performance
power-saver=powersave
```
I believe they're listed in this order because the INI file generator sorts the keys alphabetically.

### Steps to reproduce

Enable TuneD and KDE, then scroll over the battery icon in KDE's systray.

### Expected behaviour

When scrolling the power profiles should change in the order `power-saver` ← `balanced` → `performance`, like the applet's slider shows.

### Screenshots

https://github.com/user-attachments/assets/9718b959-45bd-4877-a432-c43b83d720ac

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 25.11 (Xantusia), 25.11.20260118.77ef7a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/k2qc4rkw61g6927q0wf040vssy7z51a1-source`

### Notify maintainers

@getchoo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/482325
