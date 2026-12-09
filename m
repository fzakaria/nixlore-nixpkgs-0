From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teams-for-linux: does not exit on SIGTERM
Date: Wed, 09 Dec 2026 13:54:24 +0000
Message-ID: <599839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599839
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

When `teams-for-linux` is sent a `SIGTERM`, it does not exit cleanly. This causes about 90 seconds of delay on shutdown, reboot and logout. This appears to match [a bug](https://github.com/IsmaelMartinez/teams-for-linux/issues/3032) that occurs on the Flatpak release, but not on the Appimage release, which leads me to believe that perhaps the way NixOS packages the application is the cause of the bug appearing on NixOS.

It can be verified that this application is the root cause by running `journalctl --user -e --boot -1` after a reboot.

### Steps to reproduce

Shutdown, reboot or log out while Teams is running.

### Minimal reproducer

```nix

```

### Expected behaviour

The app exits cleanly and immediately when requested.

### Screenshots

_No response_

### Relevant log output

```console
Dec 10 00:32:11 yzma teams-for-linux.desktop[2682]: 00:32:11.585 › (node:2682) electron: Error sending from webContents: Render frame was disposed before WebFrameMain could be accessed
Dec 10 00:32:11 yzma teams-for-linux.desktop[2682]: 00:32:11.585 › (node:2682) electron: Error sending from webContents: Render frame was disposed before WebFrameMain could be accessed
Dec 10 00:32:11 yzma teams-for-linux.desktop[2682]: 00:32:11.586 › (node:2682) electron: Error sending from webContents: Render frame was disposed before WebFrameMain could be accessed
Dec 10 00:32:11 yzma teams-for-linux.desktop[2682]: 00:32:11.586 › (node:2682) electron: Error sending from webContents: Render frame was disposed before WebFrameMain could be accessed
Dec 10 00:32:11 yzma teams-for-linux.desktop[2682]: 00:32:11.586 › (node:2682) electron: Error sending from webContents: Render frame was disposed before WebFrameMain could be accessed
Dec 10 00:32:11 yzma teams-for-linux.desktop[2682]: 00:32:11.586 › (node:2682) electron: Error sending from webContents: Render frame was disposed before WebFrameMain could be accessed
Dec 10 00:32:11 yzma teams-for-linux.desktop[2682]: 00:32:11.586 › (node:2682) electron: Error sending from webContents: Render frame was disposed before WebFrameMain could be accessed
Dec 10 00:32:11 yzma teams-for-linux.desktop[2682]: 00:32:11.586 › (node:2682) electron: Error sending from webContents: Render frame was disposed before WebFrameMain could be accessed
Dec 10 00:32:11 yzma teams-for-linux.desktop[2682]: 00:32:11.586 › (node:2682) electron: Error sending from webContents: Render frame was disposed before WebFrameMain could be accessed
Dec 10 00:32:11 yzma teams-for-linux.desktop[2682]: 00:32:11.586 › (node:2682) electron: Error sending from webContents: Render frame was disposed before WebFrameMain could be accessed
Dec 10 00:32:20 yzma systemd[2328]: app-teams\x2dfor\x2dlinux-2682.scope: Stopping timed out. Killing.
Dec 10 00:32:20 yzma systemd[2328]: app-teams\x2dfor\x2dlinux-2682.scope: Failed with result 'timeout'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.20261203.dd3cfca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.05, nixos-25.11-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/8pzpdfjsqyh9scmnn2irimk7iyfig9sr-source`

### Notify maintainers

@muscaln @qjoly @chvp @khaneliman @HarisDotParis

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599839
