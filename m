From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vid-stab: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 18:26:09 +0000
Message-ID: <593753.patch.087163d3f5cc@nixpkgs.nixlore.dev>
In-Reply-To: <593753@nixpkgs.nixlore.dev>
References: <593753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593753/commits/087163d3f5cc46c17d026deb9f759b030b019380
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vid-stab/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/vid-stab/default.nix b/pkgs/development/libraries/vid-stab/default.nix
index 7e51c680b231..65b00ed893f7 100644
--- a/pkgs/development/libraries/vid-stab/default.nix
+++ b/pkgs/development/libraries/vid-stab/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   openmp,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,11 +25,17 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Video stabilization library";
     homepage = "http://public.hronopik.de/vid.stab/";
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
     platforms = lib.platforms.all;
+    # Upstream is aware of wrong version in .pc file; assume it will be correct at next release:
+    # https://github.com/georgmartius/vid.stab/commit/a333a94fa60fe08962116b38e902072beee66fd0
+    # https://github.com/georgmartius/vid.stab/commit/3ef501808ccae1bcb7283a9b082163a961b8ffd0
+    pkgConfigModules = [ "vidstab" ];
   };
 })
