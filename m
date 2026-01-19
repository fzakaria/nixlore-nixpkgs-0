From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teyjus: fix build by using GCC 14
Date: Mon, 19 Jan 2026 16:26:44 +0000
Message-ID: <481681.patch.ee906d56db00@nixpkgs.nixlore.dev>
In-Reply-To: <481681@nixpkgs.nixlore.dev>
References: <481681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481681/commits/ee906d56db00af40f7b9d5672a419d4f303fa6e9
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/teyjus/default.nix | 9 +++++----
 pkgs/top-level/all-packages.nix               | 1 +
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/teyjus/default.nix b/pkgs/development/compilers/teyjus/default.nix
index 50a962ac409f..813a4d751bfc 100644
--- a/pkgs/development/compilers/teyjus/default.nix
+++ b/pkgs/development/compilers/teyjus/default.nix
@@ -2,18 +2,19 @@
   lib,
   fetchFromGitHub,
   buildDunePackage,
+  stdenv,
   flex,
   bison,
 }:
 
-buildDunePackage rec {
+(buildDunePackage.override { inherit stdenv; }) (finalAttrs: {
   pname = "teyjus";
   version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "teyjus";
     repo = "teyjus";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-N4XKDd0NFr501PYUdb7PM2sWh0uD1/SUFXoMr10f064=";
   };
 
@@ -31,9 +32,9 @@ buildDunePackage rec {
   meta = {
     description = "Efficient implementation of the Lambda Prolog language";
     homepage = "https://github.com/teyjus/teyjus";
-    changelog = "https://github.com/teyjus/teyjus/releases/tag/v${version}";
+    changelog = "https://github.com/teyjus/teyjus/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.bcdarwin ];
     platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45b43e5a3a73..22bf83b8064e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5096,6 +5096,7 @@ with pkgs;
 
   teyjus = callPackage ../development/compilers/teyjus {
     inherit (ocaml-ng.ocamlPackages_4_14) buildDunePackage;
+    stdenv = gcc14Stdenv;
   };
 
   urweb = callPackage ../development/compilers/urweb {
