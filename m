From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] {gsoap,voms}: enable on darwin
Date: Sun, 21 Dec 2025 13:16:21 +0000
Message-ID: <472956.patch.27211501a45b@nixpkgs.nixlore.dev>
In-Reply-To: <472956@nixpkgs.nixlore.dev>
References: <472956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472956/commits/27211501a45b1499545af553969ea402098cfd04
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a634d9ca111b9930a23677949ec4c27410148ab8)
---
 pkgs/by-name/gs/gsoap/package.nix | 7 +++++--
 pkgs/by-name/vo/voms/package.nix  | 7 +++++--
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gs/gsoap/package.nix b/pkgs/by-name/gs/gsoap/package.nix
index ff0d0374923a..e534ca3cf575 100644
--- a/pkgs/by-name/gs/gsoap/package.nix
+++ b/pkgs/by-name/gs/gsoap/package.nix
@@ -66,7 +66,10 @@ stdenv.mkDerivation rec {
     # 3. Proprietary commercial software development license (removes GPL
     #    restrictions)
     license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ bjornfor ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      bjornfor
+      veprbl
+    ];
   };
 }
diff --git a/pkgs/by-name/vo/voms/package.nix b/pkgs/by-name/vo/voms/package.nix
index 7746c13ff1b4..d35bc79892a8 100644
--- a/pkgs/by-name/vo/voms/package.nix
+++ b/pkgs/by-name/vo/voms/package.nix
@@ -88,7 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://italiangrid.github.io/voms/";
     changelog = "https://github.com/italiangrid/voms/blob/master/ChangeLog";
     license = lib.licenses.asl20;
-    platforms = lib.platforms.linux; # gsoap is currently Linux-only in Nixpkgs
-    maintainers = with lib.maintainers; [ ShamrockLee ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      ShamrockLee
+      veprbl
+    ];
   };
 })
