From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] visualvm: actually install desktop file
Date: Wed, 23 Sep 2026 12:20:34 +0000
Message-ID: <566170.patch.ba82dfd41ae9@nixpkgs.nixlore.dev>
In-Reply-To: <566170@nixpkgs.nixlore.dev>
References: <566170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566170/commits/ba82dfd41ae9fe4d85c30efc70e6a302a3bee4f0
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visualvm/package.nix | 28 +++++++++++++++++++---------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vi/visualvm/package.nix b/pkgs/by-name/vi/visualvm/package.nix
index d0a368acf71e..9c6bf9cdcccb 100644
--- a/pkgs/by-name/vi/visualvm/package.nix
+++ b/pkgs/by-name/vi/visualvm/package.nix
@@ -4,6 +4,7 @@
   lib,
   makeWrapper,
   makeDesktopItem,
+  copyDesktopItems,
   jdk,
 }:
 
@@ -18,18 +19,25 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-4Ub14FKOp2toMMuIaWJZ2pvE34UJ4m++Psoh8KdCe2M=";
   };
 
-  desktopItem = makeDesktopItem {
-    name = "visualvm";
-    exec = "visualvm";
-    comment = "Java Troubleshooting Tool";
-    desktopName = "VisualVM";
-    genericName = "Java Troubleshooting Tool";
-    categories = [ "Development" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "visualvm";
+      exec = "visualvm";
+      comment = "Java Troubleshooting Tool";
+      desktopName = "VisualVM";
+      genericName = "Java Troubleshooting Tool";
+      categories = [ "Development" ];
+    })
+  ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
 
   installPhase = ''
+    runHook preInstall
+
     find . -type f -name "*.dll" -o -name "*.exe"  -delete;
 
     substituteInPlace etc/visualvm.conf \
@@ -37,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "/path/to/jdk" "${jdk.home}" \
 
     cp -r . $out
+
+    runHook postInstall
   '';
 
   meta = {
