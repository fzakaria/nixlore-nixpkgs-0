From: "ben-kuhn" <ben-kuhn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] orca-slicer: force GDK_BACKEND=x11 to fix unresponsive UI on Wayland
Date: Mon, 13 Apr 2026 18:18:23 +0000
Message-ID: <509657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509657
X-GitHub-Login: ben-kuhn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OrcaSlicer and its startup wizard are completely unresponsive when launched under a Wayland session. The application opens but does not respond to any mouse or keyboard input without this workaround.

Setting `GDK_BACKEND=x11` forces the application to use XWayland, which resolves the issue.

Tested on: x86_64-linux, NixOS with GNOME/Wayland

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509657
base-commit: 0f94bb0d8954e8368a8ef716135c89f3143de178
