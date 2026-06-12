From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wayvnc: 0.9.1 -> 0.10.0
Date: Fri, 12 Jun 2026 21:13:33 +0000
Message-ID: <531152.patch.db6647a0b51c@nixpkgs.nixlore.dev>
In-Reply-To: <531152@nixpkgs.nixlore.dev>
References: <531152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531152/commits/db6647a0b51cde3b4ecc791a1e29b3667d668399
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/any1/wayvnc/compare/v0.9.1...v0.10.0

Changelog: https://github.com/any1/wayvnc/releases/tag/v0.10.0
(cherry picked from commit e7362d22b944e6a6cbf781b1593dd11db02af011)
---
 pkgs/by-name/wa/wayvnc/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wa/wayvnc/package.nix b/pkgs/by-name/wa/wayvnc/package.nix
index d300c7b36fe7..e9adab82fde4 100644
--- a/pkgs/by-name/wa/wayvnc/package.nix
+++ b/pkgs/by-name/wa/wayvnc/package.nix
@@ -9,6 +9,7 @@
   wayland-scanner,
   aml,
   jansson,
+  libdrm,
   libxkbcommon,
   libgbm,
   neatvnc,
@@ -19,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wayvnc";
-  version = "0.9.1";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "any1";
     repo = "wayvnc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LINzkC18gitj1a8Giqlt/6LyydOdV+8YXRJmuxT/Nq8=";
+    hash = "sha256-+CAH2jcIIQqImonWeWxMQyTtEEuuQlaGyl/ajPfClh8=";
   };
 
   strictDeps = true;
@@ -45,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     aml
     jansson
+    libdrm
     libxkbcommon
     libgbm
     neatvnc
@@ -54,10 +56,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
-    (lib.mesonBool "tests" true)
+    (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
   ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  __structuredAttrs = true;
 
   meta = {
     description = "VNC server for wlroots based Wayland compositors";
@@ -68,11 +72,11 @@ stdenv.mkDerivation (finalAttrs: {
       headless one, so it is also possible to run wayvnc without a physical
       display attached.
     '';
-    mainProgram = "wayvnc";
-    inherit (finalAttrs.src.meta) homepage;
+    homepage = "https://github.com/any1/wayvnc";
     changelog = "https://github.com/any1/wayvnc/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.isc;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ nickcao ];
+    mainProgram = "wayvnc";
   };
 })
