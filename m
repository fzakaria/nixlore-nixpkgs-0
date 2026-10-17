From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] librist: specify and test meta.pkgConfigModules
Date: Sat, 17 Oct 2026 14:15:56 +0000
Message-ID: <575279.patch.713ce39d93a8@nixpkgs.nixlore.dev>
In-Reply-To: <575279@nixpkgs.nixlore.dev>
References: <575279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575279/commits/713ce39d93a8801d8ec80857f282d18e2934a4d3
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librist/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index 918743e08e8f..4daa608a2d90 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  testers,
   fetchFromGitLab,
   meson,
   ninja,
@@ -45,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     mbedtls
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Library that can be used to easily add the RIST protocol to your application";
     homepage = "https://code.videolan.org/rist/librist";
@@ -55,5 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [ raphaelr ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "librist" ];
   };
 })
