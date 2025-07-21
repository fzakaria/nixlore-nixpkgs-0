From: "thtrf" <r3769.tv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] satisfactorymodmanager: use webkitgtk2-4.1
Date: Mon, 21 Jul 2025 09:16:59 +0000
Message-ID: <427099.patch.8a629b8543e6@nixpkgs.nixlore.dev>
In-Reply-To: <427099@nixpkgs.nixlore.dev>
References: <427099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427099/commits/8a629b8543e65d17b14ab3f4fee63fde47538f2e
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satisfactorymodmanager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/satisfactorymodmanager/package.nix b/pkgs/by-name/sa/satisfactorymodmanager/package.nix
index 248a1b3fe428..3f1b73e63d3f 100644
--- a/pkgs/by-name/sa/satisfactorymodmanager/package.nix
+++ b/pkgs/by-name/sa/satisfactorymodmanager/package.nix
@@ -65,7 +65,7 @@ buildGoModule rec {
   # running this caches some additional dependencies for the FOD
   overrideModAttrs = {
     preBuild = ''
-      wails build
+      wails build -tags webkit2_41 # 4.0 EOL
     '';
   };
 
@@ -75,7 +75,7 @@ buildGoModule rec {
 
   buildPhase = ''
     runHook preBuild
-    wails build
+    wails build -tags webkit2_41 # 4.0 EOL
     runHook postBuild
   '';
 
