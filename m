From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nss_latest: 3.134 -> 3.135
Date: Wed, 09 Dec 2026 19:26:22 +0000
Message-ID: <599988.patch.aab48e05a532@nixpkgs.nixlore.dev>
In-Reply-To: <599988@nixpkgs.nixlore.dev>
References: <599988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599988/commits/aab48e05a5321306be70264b28018b3304a64c04
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24014f1873e1a973418932d804715ccef0ea38e8)
---
 pkgs/development/libraries/nss/generic.nix | 7 ++++++-
 pkgs/development/libraries/nss/latest.nix  | 4 ++--
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index ac0f11d02d85..7a748e378722 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -29,6 +29,7 @@
 
 let
   underscoreVersion = lib.replaceStrings [ "." ] [ "_" ] version;
+  pre_3_135 = lib.versionOlder version "3.135";
 in
 stdenv.mkDerivation rec {
   pname = "nss";
@@ -172,9 +173,13 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
+  ''
+  + lib.optionalString pre_3_135 ''
     rm -rf $out/private
+  ''
+  + ''
     find $out -name "*.TOC" -delete
-    mv $out/public $out/include
+    mv ${if pre_3_135 then "$out" else "../dist"}/public $out/include
 
     ln -s lib $out/lib64
 
diff --git a/pkgs/development/libraries/nss/latest.nix b/pkgs/development/libraries/nss/latest.nix
index 9ec7654afb5f..384bc4d76d26 100644
--- a/pkgs/development/libraries/nss/latest.nix
+++ b/pkgs/development/libraries/nss/latest.nix
@@ -5,8 +5,8 @@
 #       Example: nix-shell ./maintainers/scripts/update.nix --argstr package cacert
 
 import ./generic.nix {
-  version = "3.134";
-  hash = "sha256-xTAKUzXyPcuLiDZxIixd0/WOaH785MAS6CaypZonM08=";
+  version = "3.135";
+  hash = "sha256-bTdaE66bojcUwNV3oCIxwgGUt1niBDEbNL+k623p5zs=";
   filename = "latest.nix";
   versionRegex = "NSS_(\\d+)_(\\d+)(?:_(\\d+))?_RTM";
 }
