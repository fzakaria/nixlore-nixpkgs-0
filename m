From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] android-translation-layer: support aarch64 cross compilation
Date: Wed, 09 Sep 2026 12:33:06 +0000
Message-ID: <561591.patch.290c28d4a131@nixpkgs.nixlore.dev>
In-Reply-To: <561591@nixpkgs.nixlore.dev>
References: <561591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561591/commits/290c28d4a1316ee1aa646000dc6b5d7f5d94b427
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-translation-layer/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/an/android-translation-layer/package.nix b/pkgs/by-name/an/android-translation-layer/package.nix
index f3094716ea48..18954d3ea234 100644
--- a/pkgs/by-name/an/android-translation-layer/package.nix
+++ b/pkgs/by-name/an/android-translation-layer/package.nix
@@ -24,6 +24,7 @@
   makeWrapper,
   nixosTests,
   bintools,
+  buildPackages,
 }:
 
 stdenv.mkDerivation {
@@ -51,6 +52,15 @@ stdenv.mkDerivation {
       --replace-fail '@out@' "$out"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  depsBuildBuild = [
+    buildPackages.glib
+    buildPackages.wayland-scanner
+    buildPackages.art-standalone
+  ];
+
   nativeBuildInputs = [
     makeWrapper
     meson
