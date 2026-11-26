From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lv2: enable structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 12:57:14 +0000
Message-ID: <593606.patch.ac397fef3bf9@nixpkgs.nixlore.dev>
In-Reply-To: <593606@nixpkgs.nixlore.dev>
References: <593606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593606/commits/ac397fef3bf923445d5bffa4256a7b82e2d86b1b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lv/lv2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lv/lv2/package.nix b/pkgs/by-name/lv/lv2/package.nix
index 412f76fb779c..81ed21f3d1ca 100644
--- a/pkgs/by-name/lv/lv2/package.nix
+++ b/pkgs/by-name/lv/lv2/package.nix
@@ -7,6 +7,7 @@
 
   pipewire,
   gitUpdater,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       inherit pipewire;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
     updateScript = gitUpdater {
       # No nicer place to find latest release.
@@ -59,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://lv2plug.in";
     description = "Plugin standard for audio systems";
@@ -66,5 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "lv2" ];
   };
 })
