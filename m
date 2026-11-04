From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] rubberband: run tests
Date: Wed, 04 Nov 2026 09:25:28 +0000
Message-ID: <583118.patch.85bb2e2b4675@nixpkgs.nixlore.dev>
In-Reply-To: <583118@nixpkgs.nixlore.dev>
References: <583118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583118/commits/85bb2e2b4675d543307a5f161b26ca34071cc0da
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rubberband/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
index 53a18a59ccfe..7e3b32a8e8b7 100644
--- a/pkgs/by-name/ru/rubberband/package.nix
+++ b/pkgs/by-name/ru/rubberband/package.nix
@@ -12,6 +12,7 @@
   ladspa-header,
   meson,
   ninja,
+  boost,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     jdk_headless
   ];
+
   buildInputs = [
     libsamplerate
     libsndfile
@@ -46,12 +48,18 @@ stdenv.mkDerivation (finalAttrs: {
     ladspa-header
     lv2
   ];
+
+  checkInputs = [
+    boost
+  ];
+
+  mesonFlags = [
+    (lib.mesonEnable "tests" finalAttrs.doCheck)
+  ];
+
   makeFlags = [ "AR:=$(AR)" ];
 
-  # TODO: package boost-test, so we can run the test suite. (Currently it fails
-  # to find libboost_unit_test_framework.a.)
-  mesonFlags = [ "-Dtests=disabled" ];
-  doCheck = false;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   meta = {
     description = "High quality software library for audio time-stretching and pitch-shifting";
