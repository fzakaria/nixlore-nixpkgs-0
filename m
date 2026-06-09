From: "capsudo" <capsudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beeper: badge count not provided on launcher icon
Date: Tue, 09 Jun 2026 10:03:48 +0000
Message-ID: <529862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529862
X-GitHub-Login: capsudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

A badge count is the red little dot showing number of unread threads on launcher icon. On Gnome or KDE this is implemented by using DBUS signals Unity Launcher API. 

Beeper calls Electron's app.setBadgeCount(), and Electron implements it using libunity which is loaded dynamically. But the AppImage does not bundle libunity, and the nixpkgs package does not provide it. Therefore badges do not work.

Note: Electron removed this implementation in Electron 44 but it might be a while before Beeper switches to it so it could be fixed in the meantime (Current version of Beeper from nix pkgs 25.11 ( (v4.2.179) uses Electron 38 and Beeper from nixos-unstable (v4.2.892) uses Electron 41).

### Steps to reproduce

Must use a shell that supports badges. In my case I use Gnome with Dash to Dock extension.

1. Open Beeper
2. Mark some threads as unread
3. Launcher icon shows no badge


### Expected behaviour

Launcher icon should show a red badge with number = unread threads

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.84, NixOS, 25.11 (Xantusia), 25.11.20260429.755f5aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/fm3z9r7r90yh8l7ai6cn6gsrp6h27ira-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/529862
