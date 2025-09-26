From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fltk{,14}: add update script
Date: Fri, 26 Sep 2025 12:05:21 +0000
Message-ID: <446331.patch.d1fb29386a71@nixpkgs.nixlore.dev>
In-Reply-To: <446331@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331/commits/d1fb29386a716e6ed8cf828dbca3914d8caedf9f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fltk/1.4.nix     | 9 +++++++++
 pkgs/development/libraries/fltk/default.nix | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
index a1662eeb665c..a83ef702d631 100644
--- a/pkgs/development/libraries/fltk/1.4.nix
+++ b/pkgs/development/libraries/fltk/1.4.nix
@@ -41,6 +41,8 @@
   wayland-scanner,
 
   withExamples ? (stdenv.buildPlatform == stdenv.hostPlatform),
+
+  nix-update-script,
 }:
 
 # pango support depends on Xft
@@ -197,6 +199,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/$out/" "/"
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "release-(1\\.4\\.[0-9.]+)"
+    ];
+  };
+
   meta = {
     description = "C++ cross-platform lightweight GUI library";
     homepage = "https://www.fltk.org";
diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
index 397ccb7cbeee..548646f3386d 100644
--- a/pkgs/development/libraries/fltk/default.nix
+++ b/pkgs/development/libraries/fltk/default.nix
@@ -33,6 +33,8 @@
 
   withExamples ? (stdenv.buildPlatform == stdenv.hostPlatform),
   withShared ? true,
+
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -180,6 +182,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/$out/" "/"
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "release-(1\\.3\\.[0-9.]+)"
+    ];
+  };
+
   meta = {
     description = "C++ cross-platform lightweight GUI library";
     homepage = "https://www.fltk.org";
