From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqglviewer: fix license
Date: Wed, 07 Oct 2026 17:09:21 +0000
Message-ID: <571421.patch.a4b782e7c3a9@nixpkgs.nixlore.dev>
In-Reply-To: <571421@nixpkgs.nixlore.dev>
References: <571421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571421/commits/a4b782e7c3a94713544870875ff43522d48b0207
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/libraries/libqglviewer/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libqglviewer/default.nix b/pkgs/development/libraries/libqglviewer/default.nix
index f272149898c4..5cbdb6b79cad 100644
--- a/pkgs/development/libraries/libqglviewer/default.nix
+++ b/pkgs/development/libraries/libqglviewer/default.nix
@@ -44,7 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C++ library based on Qt that eases the creation of OpenGL 3D viewers";
     homepage = "https://github.com/GillesDebunne/libQGLViewer";
-    license = lib.licenses.gpl2;
+    license =
+      with lib.licenses;
+      OR [
+        gpl2Only
+        gpl3Only
+      ];
     platforms = lib.platforms.all;
   };
 })
