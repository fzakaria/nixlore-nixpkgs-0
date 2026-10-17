From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] librist: add obs-studio and ffmpeg to passthru.tests
Date: Sat, 17 Oct 2026 14:15:59 +0000
Message-ID: <575279.patch.d1e68207d8dc@nixpkgs.nixlore.dev>
In-Reply-To: <575279@nixpkgs.nixlore.dev>
References: <575279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575279/commits/d1e68207d8dc0d623d613fe5675439b653148f37
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librist/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index 2f332d2c3b2d..36f1b3c8d5b2 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -9,6 +9,10 @@
   cjson,
   cmocka,
   mbedtls,
+
+  # for passthru.tests
+  ffmpeg-headless,
+  obs-studio,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -58,7 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
   # needs disabledTest support
   doCheck = false;
 
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    inherit ffmpeg-headless obs-studio;
+  };
 
   meta = {
     description = "Library that can be used to easily add the RIST protocol to your application";
