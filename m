From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayland-scanner: define `meta.pkgConfigModules`
Date: Fri, 24 Oct 2025 04:10:20 +0000
Message-ID: <455121.patch.dfa34da489aa@nixpkgs.nixlore.dev>
In-Reply-To: <455121@nixpkgs.nixlore.dev>
References: <455121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455121/commits/dfa34da489aa27af648e10e5122072b96b70d283
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wayland/scanner.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wayland/scanner.nix b/pkgs/development/libraries/wayland/scanner.nix
index 55366ac5c16c..844092c5eab0 100644
--- a/pkgs/development/libraries/wayland/scanner.nix
+++ b/pkgs/development/libraries/wayland/scanner.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  testers,
   wayland,
   meson,
   pkg-config,
@@ -10,7 +11,7 @@
   libxml2,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wayland-scanner";
   inherit (wayland) version src;
 
@@ -41,10 +42,18 @@ stdenv.mkDerivation {
     libxml2
   ];
 
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
+  };
+
   meta = with lib; {
     inherit (wayland.meta) homepage license maintainers;
     mainProgram = "wayland-scanner";
     description = "C code generator for Wayland protocol XML files";
     platforms = platforms.unix;
+    pkgConfigModules = [ "wayland-scanner" ];
   };
-}
+})
