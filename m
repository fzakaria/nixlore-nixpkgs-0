From: "raingloom" <raingloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pika-backup: scheduled backup possibly broken
Date: Wed, 20 May 2026 19:16:24 +0000
Message-ID: <522343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522343
X-GitHub-Login: raingloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Trying to enable scheduled backups in Pika results in an error in a pop-up window and on the console, but the check mark in the UI does get enabled.

### Steps to reproduce

1. `nix-shell -p pika-backup`
2. launch it with `pika-backup`
3. click `Setup Backup`
4. choose `Location on Disk`
5. create `/tmp/pika-test` and choose it as backup target
6. choose `Unencrypted` (just to ease setup)
7. click `Create`
8. click `Schedule` tab
9. enable `Regularly Create Backups`
10. get an error

### Expected behaviour

There should be no error.

### Screenshots

https://github.com/user-attachments/assets/367616df-7c74-4119-9ac9-9e36dab3da43

### Relevant log output
```console
...lots more widget warnings
(pika-backup:31662): Gtk-WARNING **: 19:31:49.351: Widget reports min width of 148 for height of 80, but min height of 136 for width of 445

(pika-backup:31662): pika-backup-WARNING **: 19:33:55.206: src/ui/utils.rs:405:0: Displaying error:
  Request to run in background failed
  org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable

(pika-backup:31662): Gtk-WARNING **: 19:33:55.269: Widget reports min width of 687 for height of 130, but min height of 130 for width of 465
...more widget warnings
```
### Additional context

It's unclear if it works regardless of the error, I didn't wait for the timer to trigger, but I'm 99% sure it's broken or the error message indicates some other problem.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3-zen1, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`

### Notify maintainers

@dotlambda @Aleksanaa @getchoo @michaelgrahamevans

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
GitHub: https://github.com/NixOS/nixpkgs/issues/522343
