From: "DzmingLi" <DzmingLi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wemeet: fix camera crash on Wayland
Date: Wed, 20 May 2026 03:18:13 +0000
Message-ID: <522135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522135
X-GitHub-Login: DzmingLi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- add a small LD_PRELOAD shim for the WeMeet libxcast.so camera renderer
- force only libxcast.so EGL display selection to use the X11 platform in Wayland sessions
- keep Qt, QtWebEngine, and other EGL callers on their normal paths

This fixes the camera crash reported in #421983. The crash is triggered by the WeMeet camera rendering path on Wayland: libxcast.so uses X11 native windows while eglGetDisplay(NULL) can select the Wayland EGL platform, so EGL later receives an X11 window through the wrong platform path.

After this fix, WeMeet should no longer crash when the camera is enabled. There is still a separate remaining Wayland limitation where the local self-preview may not show the users own camera feed inside WeMeet, but the camera is actually opened: remote participants can see the video and recordings include it.

Closes #421983

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522135
base-commit: f4bd517832390f33de64df92237cf214bcff1a7f
