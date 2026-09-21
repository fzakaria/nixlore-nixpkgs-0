From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] golden-cheetah-bin: 3.7 -> 3.8
Date: Mon, 21 Sep 2026 20:48:47 +0000
Message-ID: <565645.patch.a6fcbdab7f2c@nixpkgs.nixlore.dev>
In-Reply-To: <565645@nixpkgs.nixlore.dev>
References: <565645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565645/commits/a6fcbdab7f2c8e058fec97b24ae2d1d71ea23b9d
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GoldenCheetah/GoldenCheetah/releases/tag/v3.8
---
 pkgs/by-name/go/golden-cheetah-bin/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/golden-cheetah-bin/package.nix b/pkgs/by-name/go/golden-cheetah-bin/package.nix
index 51bef9065ab2..0fe718ca233a 100644
--- a/pkgs/by-name/go/golden-cheetah-bin/package.nix
+++ b/pkgs/by-name/go/golden-cheetah-bin/package.nix
@@ -5,12 +5,12 @@
   nix-update-script,
   fetchurl,
   makeWrapper,
-  undmg,
+  _7zz,
 }:
 
 let
   pname = "golden-cheetah";
-  version = "3.7";
+  version = "3.8";
 
   meta = {
     description = "Performance software for cyclists, runners and triathletes. This version includes the API Tokens for e.g. Strava";
@@ -48,13 +48,13 @@ let
       ;
 
     src = fetchurl {
-      url = "https://github.com/GoldenCheetah/GoldenCheetah/releases/download/v${version}/GoldenCheetah_v${builtins.substring 0 7 version}_x64.dmg";
-      hash = "sha256-AA9J3wyz2huLSGVvjA/st1kb6aDT6uQA1Ut21S1GU2M=";
+      url = "https://github.com/GoldenCheetah/GoldenCheetah/releases/download/v${version}/GoldenCheetah_v${builtins.substring 0 7 version}_arm64.dmg";
+      hash = "sha256-mOdaYtdqR4O5IpPuZ40gng64/WtNKHVU7H86EYMk4LM=";
     };
 
     nativeBuildInputs = [
       makeWrapper
-      undmg
+      _7zz
     ];
     dontBuild = true;
 
@@ -76,7 +76,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/GoldenCheetah/GoldenCheetah/releases/download/v${version}/GoldenCheetah_v${builtins.substring 0 7 version}_x64.AppImage";
-      hash = "sha256-teWMDChmC2oWG3UJWTtHVXzIzi2khdkzMkMDFTTI6w8=";
+      hash = "sha256-qOluTrvyUEQ89B/brIKJKlZxVkZRVpswCysNW7VJFy0=";
     };
 
     extraPkgs = pkgs: [
