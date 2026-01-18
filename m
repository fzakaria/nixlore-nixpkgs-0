From: "Colorman" <foss@colorman.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] argononed: unstable-2022-03-25 -> 0.4.1-unstable-2025-12-26
Date: Sun, 18 Jan 2026 00:40:15 +0000
Message-ID: <481187.patch.16e573154e87@nixpkgs.nixlore.dev>
In-Reply-To: <481187@nixpkgs.nixlore.dev>
References: <481187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481187/commits/16e573154e8724a7d0cc7b02d4f4d840f4893f65
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-hardcoded-reboot-poweroff-paths.patch | 32 +++++++++----------
 pkgs/by-name/ar/argononed/package.nix         |  7 ++--
 2 files changed, 19 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ar/argononed/fix-hardcoded-reboot-poweroff-paths.patch b/pkgs/by-name/ar/argononed/fix-hardcoded-reboot-poweroff-paths.patch
index 88bcb6ddd25e..f7098f72c54f 100644
--- a/pkgs/by-name/ar/argononed/fix-hardcoded-reboot-poweroff-paths.patch
+++ b/pkgs/by-name/ar/argononed/fix-hardcoded-reboot-poweroff-paths.patch
@@ -1,18 +1,18 @@
 --- a/src/argononed.c
 +++ b/src/argononed.c
-@@ -783,13 +783,13 @@
-     {
-         log_message(LOG_DEBUG, "EXEC REBOOT");
-         sync();
--        system("/sbin/reboot");
-+        system("/run/current-system/sw/bin/reboot");
-     }
-     if (count >= 39 && count <= 41)
-     {
-         log_message(LOG_DEBUG, "EXEC SHUTDOWN");
-         sync();
--        system("/sbin/poweroff");
-+        system("/run/current-system/sw/bin/poweroff");
-     }
- #else
-     log_message(LOG_INFO,"Daemon Ready");
+@@ -665,13 +665,13 @@
+         {
+             log_message(LOG_DEBUG, "EXEC REBOOT");
+             sync();
+-            system("/sbin/reboot");
++            system("/run/current-system/sw/bin/reboot");
+         }
+         if (count >= 39 && count <= 41)
+         {
+             log_message(LOG_DEBUG, "EXEC SHUTDOWN");
+             sync();
+-            system("/sbin/poweroff");
++            system("/run/current-system/sw/bin/poweroff");
+         }
+     } else {
+         log_message(LOG_INFO + LOG_BOLD,"Daemon Ready");
diff --git a/pkgs/by-name/ar/argononed/package.nix b/pkgs/by-name/ar/argononed/package.nix
index 3dd9495a8c76..3d3325719284 100644
--- a/pkgs/by-name/ar/argononed/package.nix
+++ b/pkgs/by-name/ar/argononed/package.nix
@@ -5,16 +5,15 @@
   dtc,
   installShellFiles,
 }:
-
 stdenv.mkDerivation {
   pname = "argononed";
-  version = "unstable-2022-03-26";
+  version = "0.4.1-unstable-2025-12-26";
 
   src = fetchFromGitLab {
     owner = "DarkElvenAngel";
     repo = "argononed";
-    rev = "97c4fa07fc2c09ffc3bd86e0f6319d50fa639578";
-    hash = "sha256-5/xUYbprRiwD+FN8V2cUpHxnTbBkEsFG2wfsEXrCrgQ=";
+    rev = "34d70b3bb1b2a8ba4b146ba7d9962dd0d925e67e";
+    hash = "sha256-f7YGoky4C5P/Iyez3kuLEKU/yWKZ4Dh6Cy//PAKMYuU=";
   };
 
   patches = [ ./fix-hardcoded-reboot-poweroff-paths.patch ];
