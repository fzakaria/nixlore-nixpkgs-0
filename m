From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libphonenumber: add cmake config test
Date: Mon, 28 Sep 2026 14:36:31 +0000
Message-ID: <567892.patch.d31d2cf7643f@nixpkgs.nixlore.dev>
In-Reply-To: <567892@nixpkgs.nixlore.dev>
References: <567892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567892/commits/d31d2cf7643f86313085b8a22dbd6aac1306cfb2
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libphonenumber/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libphonenumber/package.nix b/pkgs/by-name/li/libphonenumber/package.nix
index 92c73c7293aa..92bbaf2dabd0 100644
--- a/pkgs/by-name/li/libphonenumber/package.nix
+++ b/pkgs/by-name/li/libphonenumber/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  testers,
   stdenv,
   fetchFromGitHub,
   buildPackages,
@@ -97,6 +98,13 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeFeature "PROTOC_BIN" (lib.getExe buildPackages.protobuf))
     ];
 
+  passthru.tests = {
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+      moduleNames = [ "libphonenumber" ];
+    };
+  };
+
   meta = {
     changelog = "https://github.com/google/libphonenumber/blob/${finalAttrs.src.tag}/release_notes.txt";
     description = "Google's i18n library for parsing and using phone numbers";
