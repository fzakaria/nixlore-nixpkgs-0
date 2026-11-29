From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libxcrypt: move function args into default.nix
Date: Sun, 29 Nov 2026 17:04:49 +0000
Message-ID: <595130.patch.69cdfa74290d@nixpkgs.nixlore.dev>
In-Reply-To: <595130@nixpkgs.nixlore.dev>
References: <595130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595130/commits/69cdfa74290de2bf37eb8284f6d5a000eb158a13
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxcrypt/default.nix | 11 ++++++++---
 pkgs/top-level/all-packages.nix                  |  8 +-------
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
index f544316ae51e..52fe50a5a980 100644
--- a/pkgs/development/libraries/libxcrypt/default.nix
+++ b/pkgs/development/libraries/libxcrypt/default.nix
@@ -1,15 +1,20 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  perl,
+  buildPackages,
   # Update the enabled crypt scheme ids in passthru when the enabled hashes change
   enableHashes ? "strong",
   nixosTests,
   runCommand,
   python3,
 }:
-
+let
+  fetchurl = stdenv.fetchurlBoot;
+  perl = buildPackages.perl.override {
+    enableCrypt = false;
+    fetchurl = stdenv.fetchurlBoot;
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxcrypt";
   version = "4.5.2";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31443362e4a6..5e53ea1fb203 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5630,13 +5630,7 @@ with pkgs;
 
   libwpd_08 = callPackage ../development/libraries/libwpd/0.8.nix { };
 
-  libxcrypt = callPackage ../development/libraries/libxcrypt {
-    fetchurl = stdenv.fetchurlBoot;
-    perl = buildPackages.perl.override {
-      enableCrypt = false;
-      fetchurl = stdenv.fetchurlBoot;
-    };
-  };
+  libxcrypt = callPackage ../development/libraries/libxcrypt { };
   libxcrypt-legacy = libxcrypt.override { enableHashes = "all"; };
 
   libxkbcommon = libxkbcommon_8;
