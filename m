From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome: document that flashback requires xserver
Date: Sat, 12 Sep 2026 13:32:20 +0000
Message-ID: <562593.patch.e2d77bcca397@nixpkgs.nixlore.dev>
In-Reply-To: <562593@nixpkgs.nixlore.dev>
References: <562593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562593/commits/e2d77bcca397ec69abc4ea859520092d45833702
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was probably forgotten when GNOME switched to Wayland by default.
---
 nixos/modules/services/desktop-managers/gnome.md | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/gnome.md b/nixos/modules/services/desktop-managers/gnome.md
index 114bd9e63124..f94b0d7f6432 100644
--- a/nixos/modules/services/desktop-managers/gnome.md
+++ b/nixos/modules/services/desktop-managers/gnome.md
@@ -69,7 +69,10 @@ You can install GNOME core developer tools with:
 GNOME Flashback provides a desktop environment based on the classic GNOME 2 architecture. You can enable the default GNOME Flashback session, which uses the Metacity window manager, with:
 
 ```nix
-{ services.desktopManager.gnome.flashback.enableMetacity = true; }
+{
+  services.xserver.enable = true;
+  services.desktopManager.gnome.flashback.enableMetacity = true;
+}
 ```
 
 It is also possible to create custom sessions that replace Metacity with a different window manager using [](#opt-services.desktopManager.gnome.flashback.customSessions).
