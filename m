From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alcom: crash on launch
Date: Wed, 20 Aug 2025 12:06:41 +0000
Message-ID: <435243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435243
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Alcom opens and then immediately closes on Wayland, renders nothing on XWayland.  Appimage technically works, but doesn't *actually* work due to the nature of NixOS.

### Steps to reproduce

Install Alcom
For XWayland, `GDK_BACKEND=x11 ALCOM`

### Expected behaviour

The  Window Opens and the software is functional

### Screenshots

https://github.com/user-attachments/assets/f6dfdc98-f8e7-4810-8e22-91b8faa024c5

### Relevant log output
```console
2025-08-20T08:02:45.522977-04:00 [DEBUG] vrc_get_vpm::io::tokio: XDG_DATA_HOME found "/home/krutonium/.local/share"
2025-08-20T08:02:45.524863-04:00 [DEBUG] vrc_get_vpm::io::tokio: initializing EnvironmentIo with config folder /home/krutonium/.local/share/VRChatCreatorCompanion
2025-08-20T08:02:45.527264-04:00 [ INFO] ALCOM::logging: logging to file /home/krutonium/.local/share/VRChatCreatorCompanion/vrc-get/gui-logs/vrc-get-2025-08-20_12-02-45.524871.log
2025-08-20T08:02:45.623935-04:00 [ WARN] tauri_utils: `APPDIR` or `APPIMAGE` environment variable found but this application was not detected as an AppImage; this might be a security issue.
2025-08-20T08:02:45.636342-04:00 [ INFO] ALCOM::deep_link_support: Desktop file created: /home/krutonium/.local/share/applications/com.anatawa12.vrc_get.desktop
2025-08-20T08:02:45.636559-04:00 [ERROR] ALCOM::deep_link_support: Failed to call update-desktop-database: No such file or directory (os error 2)
2025-08-20T08:02:46.166243-04:00 [ INFO] ALCOM::commands::uri_custom_scheme: recived request: vrc-get://localhost/global-info.js
Gdk-Message: 08:02:46.279: Error 71 (Protocol error) dispatching to Wayland display.



And if you force X11:


2025-08-20T08:03:18.374576-04:00 [DEBUG] vrc_get_vpm::io::tokio: XDG_DATA_HOME found "/home/krutonium/.local/share"
2025-08-20T08:03:18.374631-04:00 [DEBUG] vrc_get_vpm::io::tokio: initializing EnvironmentIo with config folder /home/krutonium/.local/share/VRChatCreatorCompanion
2025-08-20T08:03:18.374712-04:00 [ INFO] ALCOM::logging: logging to file /home/krutonium/.local/share/VRChatCreatorCompanion/vrc-get/gui-logs/vrc-get-2025-08-20_12-03-18.374639.log
2025-08-20T08:03:18.432102-04:00 [ WARN] tauri_utils: `APPDIR` or `APPIMAGE` environment variable found but this application was not detected as an AppImage; this might be a security issue.
2025-08-20T08:03:18.433910-04:00 [ INFO] ALCOM::deep_link_support: Desktop file created: /home/krutonium/.local/share/applications/com.anatawa12.vrc_get.desktop
2025-08-20T08:03:18.434107-04:00 [ERROR] ALCOM::deep_link_support: Failed to call update-desktop-database: No such file or directory (os error 2)
Failed to create GBM buffer of size 1059x678: Invalid argument
2025-08-20T08:03:18.903525-04:00 [ INFO] ALCOM::commands::uri_custom_scheme: recived request: vrc-get://localhost/global-info.js
2025-08-20T08:03:19.028525-04:00 [ INFO] ALCOM::commands::environment::projects: migrating projects from settings.json
2025-08-20T08:03:19.031013-04:00 [ INFO] ALCOM::commands::environment::projects: syncing information with real projects
2025-08-20T08:03:19.034182-04:00 [ INFO] ALCOM::commands::environment::projects: fetching projects
2025-08-20T08:03:19.592592-04:00 [ INFO] ALCOM::commands::start: saving window size: 1059x678, full: false


It launches but the window remains Blank.
```
### Additional context

_No response_

### System metadata
```
✔ >>  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.05 (Warbler), 25.05.20250819.a58390a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/lgzfgc1acidk895knamw9kywlhmdwv9h-source`

```
### Notify maintainers

@Scrumplex
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435243
