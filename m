From: "claymorwan" <claymorwan@fembois.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rtl88x2bu: meta info fix
Date: Thu, 04 Dec 2025 22:32:34 +0000
Message-ID: <467938.patch.868b45cc51ef@nixpkgs.nixlore.dev>
In-Reply-To: <467938@nixpkgs.nixlore.dev>
References: <467938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467938/commits/868b45cc51ef0da7485ddf563682904b22ca7df3
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              | 8 +++++---
 pkgs/os-specific/linux/rtl88x2bu/default.nix | 9 ++++++---
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5d23f40286e8..7d22aeb63819 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4921,9 +4921,11 @@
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
