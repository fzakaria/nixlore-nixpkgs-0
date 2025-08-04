From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libphonenumber: allow building without openjdk
Date: Mon, 04 Aug 2025 08:02:15 +0000
Message-ID: <430854.patch.5956f328e2ea@nixpkgs.nixlore.dev>
In-Reply-To: <430854@nixpkgs.nixlore.dev>
References: <430854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430854/commits/5956f328e2eaab43dfc40e4c63259a83eb344198
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libphonenumber/package.nix | 24 +++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libphonenumber/package.nix b/pkgs/by-name/li/libphonenumber/package.nix
index 4a71dd1bcd3c..3b4231e1d6f2 100644
--- a/pkgs/by-name/li/libphonenumber/package.nix
+++ b/pkgs/by-name/li/libphonenumber/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   buildPackages,
   cmake,
+  enableTests ? true,
   gtest,
   jre,
   pkg-config,
@@ -31,27 +32,36 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    pkg-config
+  ]
+  ++ lib.optionals enableTests [
     gtest
     jre
-    pkg-config
   ];
 
   buildInputs = [
-    boost
     icu
     protobuf
+  ]
+  ++ lib.optionals enableTests [
+    boost
   ];
 
   cmakeDir = "../cpp";
 
-  doCheck = true;
+  doCheck = enableTests;
 
   checkTarget = "tests";
 
-  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    (lib.cmakeFeature "CMAKE_CROSSCOMPILING_EMULATOR" (stdenv.hostPlatform.emulator buildPackages))
-    (lib.cmakeFeature "PROTOC_BIN" (lib.getExe buildPackages.protobuf))
-  ];
+  cmakeFlags =
+    lib.optionals (!enableTests) [
+      (lib.cmakeBool "REGENERATE_METADATA" false)
+      (lib.cmakeBool "USE_BOOST" false)
+    ]
+    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      (lib.cmakeFeature "CMAKE_CROSSCOMPILING_EMULATOR" (stdenv.hostPlatform.emulator buildPackages))
+      (lib.cmakeFeature "PROTOC_BIN" (lib.getExe buildPackages.protobuf))
+    ];
 
   meta = with lib; {
     changelog = "https://github.com/google/libphonenumber/blob/${finalAttrs.src.rev}/release_notes.txt";
