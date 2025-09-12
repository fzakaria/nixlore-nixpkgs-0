From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Feature Request: nixos/plasma6 : lockscreen time
Date: Fri, 12 Sep 2025 13:23:49 +0000
Message-ID: <442370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442370
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the proposed module

(Did not find a suitable template.)

I would like an option for KDE Plasma6 for adjusting the lockscreen timeout after wrong password.

### Additional context

After entering a wrong password in the KDE Plasma6 lockscreen one has to wait for 3 seconds until one can enter the password again. Good against brute force attacks but very annoying and too long for my taste.

This problem has been solved for other distros by [sev](https://bbs.archlinux.org/viewtopic.php?id=297600)e[ral](https://superuser.com/a/1822601) forum threads but I could not find information how to do this in nixos.
Maybe it is possible, I just do not know how. If it is possible with complicated code, it would still be nice to have a simple option to add to configuration.nix.

The file that needs change is `/nix/store/...-plasma-desktop-6.4.1/share/plasma/shells/org.kde.plasma.desktop/contents/lockscreen/LockScreenUi.qml` in the lines 172 and probably also 168:
```
        Timer {
            id: notificationRemoveTimer
            interval: 3000             <---- this number should be configurable
            onTriggered: root.notification = ""
        }
        Timer {
            id: graceLockTimer
            interval: 3000             <---- this number should be configurable
            onTriggered: {
                root.clearPassword();
                authenticator.startAuthenticating();
            }
        }
```
Since Plasma6 is not a package but a module, no Maintainers are listed in the NixOS options search, so I just mention the contributors to the Plasma6 file.

### Notify maintainers

@K900 @wolfgangwalther @omentic

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442370
