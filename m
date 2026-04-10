From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sgdboop: 1.3.1 -> 1.3.2
Date: Fri, 10 Apr 2026 20:14:21 +0000
Message-ID: <508741.patch.e769d423947c@nixpkgs.nixlore.dev>
In-Reply-To: <508741@nixpkgs.nixlore.dev>
References: <508741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508741/commits/e769d423947cd1ba62de2b12bd31b6d32452306a
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sg/sgdboop/hide_desktop_entry.patch       | 22 -------------
 pkgs/by-name/sg/sgdboop/package.nix           | 12 ++-----
 .../sg/sgdboop/remove-unused-arg.patch        | 31 -------------------
 3 files changed, 2 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/sg/sgdboop/hide_desktop_entry.patch
 delete mode 100644 pkgs/by-name/sg/sgdboop/remove-unused-arg.patch

diff --git a/pkgs/by-name/sg/sgdboop/hide_desktop_entry.patch b/pkgs/by-name/sg/sgdboop/hide_desktop_entry.patch
deleted file mode 100644
index 422c82fc4f29..000000000000
--- a/pkgs/by-name/sg/sgdboop/hide_desktop_entry.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From a4ca664abfac0b7efa7dbc48c6438bc1a5333962 Mon Sep 17 00:00:00 2001
-From: Fazzi <faaris.ansari@proton.me>
-Date: Sat, 24 May 2025 20:55:50 +0100
-Subject: [PATCH] desktopFile: hide entry from app launchers
-
----
- linux-release/com.steamgriddb.SGDBoop.desktop | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/linux-release/com.steamgriddb.SGDBoop.desktop b/linux-release/com.steamgriddb.SGDBoop.desktop
-index 9c84cdb..9899682 100644
---- a/linux-release/com.steamgriddb.SGDBoop.desktop
-+++ b/linux-release/com.steamgriddb.SGDBoop.desktop
-@@ -4,7 +4,7 @@ Comment=Apply Steam assets from SteamGridDB
- Exec=SGDBoop %U
- Terminal=false
- Type=Application
--NoDisplay=false
-+NoDisplay=true
- Icon=com.steamgriddb.SGDBoop
- MimeType=x-scheme-handler/sgdb
- Categories=Utility
diff --git a/pkgs/by-name/sg/sgdboop/package.nix b/pkgs/by-name/sg/sgdboop/package.nix
index 67b0956e985a..c6530e63ab2e 100644
--- a/pkgs/by-name/sg/sgdboop/package.nix
+++ b/pkgs/by-name/sg/sgdboop/package.nix
@@ -9,23 +9,15 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sgdboop";
-  version = "1.3.1";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "SteamGridDB";
     repo = "SGDBoop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FpVQQo2N/qV+cFhYZ1FVm+xlPHSVMH4L+irnQEMlUQs=";
+    hash = "sha256-/pXZMq80fb7Z+619ACnu/ZYWpouh59PIiruWY7l2cnQ=";
   };
 
-  patches = [
-    # Hide the app from app launchers, as it is not meant to be run directly
-    # Remove when https://github.com/SteamGridDB/SGDBoop/pull/112 is merged
-    ./hide_desktop_entry.patch
-    # remove unused arg to fix build
-    ./remove-unused-arg.patch
-  ];
-
   makeFlags = [
     # The flatpak install just copies things to /app - otherwise wants to do things with XDG
     "FLATPAK_ID=fake"
diff --git a/pkgs/by-name/sg/sgdboop/remove-unused-arg.patch b/pkgs/by-name/sg/sgdboop/remove-unused-arg.patch
deleted file mode 100644
index feea11499c22..000000000000
--- a/pkgs/by-name/sg/sgdboop/remove-unused-arg.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From 74bea8b264fa5d7ded02db66e2500ba9d72b58cf Mon Sep 17 00:00:00 2001
-From: Fazzi <faaris.ansari@proton.me>
-Date: Wed, 31 Dec 2025 20:57:45 +0000
-Subject: [PATCH] remove unused arg
-
----
- sgdboop.c | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/sgdboop.c b/sgdboop.c
-index f0d95c0..7e860f3 100644
---- a/sgdboop.c
-+++ b/sgdboop.c
-@@ -1,4 +1,4 @@
--﻿#include <stdlib.h>
-+#include <stdlib.h>
- #include <stdio.h>
- #include <string.h>
- #include <curl/curl.h>
-@@ -1276,7 +1276,7 @@ int main(int argc, char** argv)
- 					struct nonSteamApp* apps = getNonSteamApps();
- 					struct nonSteamApp* appsMods = NULL;
- 					if (includeMods) {
--						appsMods = getMods(includeMods);
-+						appsMods = getMods();
- 					}
- 
- 					// Exit with an error if nothing found
--- 
-2.51.2
-
