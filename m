From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waydroid-helper: add missing pywayland dependency, wrap adb
Date: Mon, 04 Aug 2025 21:45:33 +0000
Message-ID: <431035.patch.66ec0c99cc9d@nixpkgs.nixlore.dev>
In-Reply-To: <431035@nixpkgs.nixlore.dev>
References: <431035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431035/commits/66ec0c99cc9d0461f80c4d1acd5e433ac6ca6b95
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ayasa520 <55699692+ayasa520@users.noreply.github.com>
---
 pkgs/by-name/wa/waydroid-helper/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index 81fa878b05ab..5380a61c29d1 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -14,6 +14,7 @@
   bash,
   bindfs,
   dbus,
+  android-tools,
   e2fsprogs,
   fakeroot,
   fuse,
@@ -83,6 +84,7 @@ python3Packages.buildPythonApplication {
     httpx
     pygobject3
     pyyaml
+    pywayland
   ];
 
   strictDeps = true;
@@ -93,6 +95,7 @@ python3Packages.buildPythonApplication {
     "\${gappsWrapperArgs[@]}"
     "--prefix PATH : ${
       lib.makeBinPath [
+        android-tools
         bindfs
         e2fsprogs
         fakeroot
