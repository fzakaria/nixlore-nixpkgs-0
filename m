From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] lxde: remove scope
Date: Sat, 30 Aug 2025 22:36:06 +0000
Message-ID: <438741.patch.e85dba0ea924@nixpkgs.nixlore.dev>
In-Reply-To: <438741@nixpkgs.nixlore.dev>
References: <438741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438741/commits/e85dba0ea9241d69b823291a79ff5bf254436f38
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md |  2 ++
 pkgs/desktops/lxde/default.nix       | 26 --------------------------
 pkgs/top-level/aliases.nix           | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 --
 4 files changed, 21 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/desktops/lxde/default.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index a62e6bc0c001..a1498103e622 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -110,6 +110,8 @@
 
 - [private-gpt](https://github.com/zylon-ai/private-gpt) service has been removed by lack of maintenance upstream.
 
+- `lxde` scope has been removed, and its packages have been moved the top-level.
+
 ## Other Notable Changes {#sec-nixpkgs-release-25.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/desktops/lxde/default.nix b/pkgs/desktops/lxde/default.nix
deleted file mode 100644
index 80fe6384b877..000000000000
--- a/pkgs/desktops/lxde/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-}:
-
-lib.makeScope pkgs.newScope (
-  self: with self; {
-
-    gtk2-x11 = throw "'lxde.gtk2-x11' has been removed. Use 'gtk2-x11' directly."; # added 2025-08-31
-
-    lxappearance = throw "'lxappearance' has been moved to top-level."; # added 2025-08-31
-
-    lxappearance-gtk2 = throw "'lxappearance-gtk2' has been moved to top-level."; # added 2025-08-31
-
-    lxmenu-data = throw "'lxmenu-data' has been moved to top-level."; # added 2025-08-31
-
-    lxpanel = throw "'lxpanel' has been moved to top-level."; # added 2025-08-31
-
-    lxrandr = throw "'lxrandr' has been moved to top-level."; # added 2025-08-31
-
-    lxsession = throw "'lxsession' has been moved to top-level."; # added 2025-08-31
-
-    lxtask = throw "'lxtask' has been moved to top-level."; # added 2025-08-31
-  }
-)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 06decd7bd8db..9c4238a8848f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1471,6 +1471,25 @@ mapAliases {
   lumail = throw "'lumail' has been removed since its upstream is unavailable"; # Added 2025-05-07
   lv_img_conv = throw "'lv_img_conv' has been removed from nixpkgs as it is broken"; # Added 2024-06-18
   lxd = lib.warnOnInstantiate "lxd has been renamed to lxd-lts" lxd-lts; # Added 2024-04-01
+
+  lxde = {
+    gtk2-x11 = throw "'lxde.gtk2-x11' has been removed. Use 'gtk2-x11' directly.";
+
+    lxappearance = throw "'lxappearance' has been moved to top-level. Use 'lxappearance' directly"; # added 2025-08-31
+
+    lxappearance-gtk2 = throw "'lxappearance-gtk2' has been moved to top-level. Use 'lxappearance-gtk2' directly"; # added 2025-08-31
+
+    lxmenu-data = throw "'lxmenu-data' has been moved to top-level. Use 'lxmenu-data' directly"; # added 2025-08-31
+
+    lxpanel = throw "'lxpanel' has been moved to top-level. Use 'lxpanel' directly"; # added 2025-08-31
+
+    lxrandr = throw "'lxrandr' has been moved to top-level. Use 'lxrandr' directly"; # added 2025-08-31
+
+    lxsession = throw "'lxsession' has been moved to top-level. Use 'lxsession' directly"; # added 2025-08-31
+
+    lxtask = throw "'lxtask' has been moved to top-level. Use 'lxtask' directly"; # added 2025-08-31
+  };
+
   lxd-unwrapped = lib.warnOnInstantiate "lxd-unwrapped has been renamed to lxd-unwrapped-lts" lxd-unwrapped-lts; # Added 2024-04-01
   lxdvdrip = throw "'lxdvdrip' has been removed due to lack of upstream maintenance."; # Added 2025-06-09
   lzma = throw "'lzma' has been renamed to/replaced by 'xz'"; # Converted to throw 2024-10-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be2f0d876c39..f5debb8cafa4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14421,8 +14421,6 @@ with pkgs;
 
   ### DESKTOPS/LXDE
 
-  lxde = recurseIntoAttrs (callPackage ../desktops/lxde { });
-
   lxappearance-gtk2 = callPackage ../by-name/lx/lxappearance/package.nix {
     gtk2 = gtk2-x11;
     withGtk3 = false;
