From: "claymorwan" <claymorwan@fembois.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rtl88x2bu: meta info fix
Date: Mon, 08 Dec 2025 14:08:26 +0000
Message-ID: <468993.patch.b3e9faae6509@nixpkgs.nixlore.dev>
In-Reply-To: <468993@nixpkgs.nixlore.dev>
References: <468993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468993/commits/b3e9faae65095a12c9da7cba3a970b7cff432647
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 868b45cc51ef0da7485ddf563682904b22ca7df3)
---
 maintainers/maintainer-list.nix              | 8 +++++---
 pkgs/os-specific/linux/rtl88x2bu/default.nix | 9 ++++++---
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 271c2b74dfc1..13e3f5698ffb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4925,9 +4925,11 @@
     github = "claymorwan";
     githubId = 86072589;
     email = "claymorwan@fembois.dev";
-    keys = [{
-      fingerprint = "AA7C 29C3 A26A DB2F 80E5  294D CC5E 1DF0 6FB7 8249";
-    }];
+    keys = [
+      {
+        fingerprint = "AA7C 29C3 A26A DB2F 80E5  294D CC5E 1DF0 6FB7 8249";
+      }
+    ];
   };
   clebs = {
     email = "borja.clemente@gmail.com";
diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
index edb419287a3c..f206d6101a37 100644
--- a/pkgs/os-specific/linux/rtl88x2bu/default.nix
+++ b/pkgs/os-specific/linux/rtl88x2bu/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "rtl88x2bu";
-  version = "${kernel.version}-unstable-2025-12-4";
+  version = "${kernel.version}-unstable-2025-12-04";
 
   src = fetchFromGitHub {
     owner = "RinCat";
@@ -39,8 +39,11 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Realtek rtl88x2bu driver";
     homepage = "https://github.com/RinCat/RTL88x2BU-Linux-Driver";
-    license = licenses.gpl2;
+    license = licenses.gpl2Only;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ otavio claymorwan ];
+    maintainers = with maintainers; [
+      otavio
+      claymorwan
+    ];
   };
 }
