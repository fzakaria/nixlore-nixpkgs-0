From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cewl: 5.5.2 -> 6.2.1
Date: Tue, 16 Jun 2026 14:26:06 +0000
Message-ID: <532343.patch.e67d4f5f3bc4@nixpkgs.nixlore.dev>
In-Reply-To: <532343@nixpkgs.nixlore.dev>
References: <532343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532343/commits/e67d4f5f3bc461b27770d658d1ef12e72398e608
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/digininja/CeWL/releases/tag/6.2.1
---
 pkgs/by-name/ce/cewl/Gemfile.lock |  8 ++++----
 pkgs/by-name/ce/cewl/gemset.nix   | 26 ++++++++++++++++++--------
 pkgs/by-name/ce/cewl/package.nix  | 11 +++++++----
 3 files changed, 29 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ce/cewl/Gemfile.lock b/pkgs/by-name/ce/cewl/Gemfile.lock
index 6f9bd20b1e0f..65a86f8fadef 100644
--- a/pkgs/by-name/ce/cewl/Gemfile.lock
+++ b/pkgs/by-name/ce/cewl/Gemfile.lock
@@ -6,19 +6,19 @@ GEM
     mime-types (3.7.0)
       logger
       mime-types-data (~> 3.2025, >= 3.2025.0507)
-    mime-types-data (3.2025.0924)
+    mime-types-data (3.2026.0414)
     mini_exiftool (2.14.0)
       ostruct (>= 0.6.0)
       pstore (>= 0.1.3)
     mini_portile2 (2.8.9)
-    nokogiri (1.18.10)
+    nokogiri (1.19.3)
       mini_portile2 (~> 2.8.2)
       racc (~> 1.4)
     ostruct (0.6.3)
-    pstore (0.2.0)
+    pstore (0.2.1)
     racc (1.8.1)
     rexml (3.4.4)
-    rubyzip (3.2.2)
+    rubyzip (3.4.0)
     spider (0.7.0)
 
 PLATFORMS
diff --git a/pkgs/by-name/ce/cewl/gemset.nix b/pkgs/by-name/ce/cewl/gemset.nix
index 1fc11621b17b..19cab141ee24 100644
--- a/pkgs/by-name/ce/cewl/gemset.nix
+++ b/pkgs/by-name/ce/cewl/gemset.nix
@@ -38,10 +38,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a27k4jcrx7pvb0p59fn1frh14iy087c2aygrdkmgwsrbshvqxpj";
+      sha256 = "1k28j6ww8rf43r5i8278jvm2cq3pnzsvqm7yqpb4p93kadjlq726";
       type = "gem";
     };
-    version = "3.2025.0924";
+    version = "3.2026.0414";
   };
   mini_exiftool = {
     dependencies = [
@@ -76,10 +76,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hcwwr2h8jnqqxmf8mfb52b0dchr7pm064ingflb78wa00qhgk6m";
+      sha256 = "1s30b7h7qpyim30m8060xs415mbr3ci7i5hdg09chh1aqfx2qcbq";
       type = "gem";
     };
-    version = "1.18.10";
+    version = "1.19.3";
   };
   ostruct = {
     groups = [ "default" ];
@@ -96,10 +96,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a3lrq8k62n8bazhxgdmjykni9wv0mcjks5vi1g274i3wblcgrfn";
+      sha256 = "06icf1n6z7snygcq51zdm1zdz20cpkd4qw76s6b9wmv65h7lv403";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.2.1";
   };
   racc = {
     groups = [ "default" ];
@@ -126,10 +126,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0g2vx9bwl9lgn3w5zacl52ax57k4zqrsxg05ixf42986bww9kvf0";
+      sha256 = "0yzmmwya4zis5f7zkhhp8p92m1xh2sg6rlbnlhsvc0m3xg4rpqvd";
       type = "gem";
     };
-    version = "3.2.2";
+    version = "3.4.0";
   };
   spider = {
     groups = [ "default" ];
@@ -141,4 +141,14 @@
     };
     version = "0.7.0";
   };
+  getoptlong = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "198vy9dxyzibqdbw9jg8p2ljj9iknkyiqlyl229vz55rjxrz08zx";
+      type = "gem";
+    };
+    version = "0.2.1";
+  };
 }
diff --git a/pkgs/by-name/ce/cewl/package.nix b/pkgs/by-name/ce/cewl/package.nix
index a3cdebb0d54f..16ff14d7a948 100644
--- a/pkgs/by-name/ce/cewl/package.nix
+++ b/pkgs/by-name/ce/cewl/package.nix
@@ -1,6 +1,6 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitHub,
   bundlerEnv,
   bundlerUpdateScript,
@@ -14,12 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cewl";
-  version = "5.5.2";
+  version = "6.2.1";
+
   src = fetchFromGitHub {
     owner = "digininja";
     repo = "CeWL";
     tag = finalAttrs.version;
-    hash = "sha256-5LTZUr3OMeu1NODhIgBiVqtQnUWYfZTm73q61vT3rXc=";
+    hash = "sha256-wMTGAB4P925z2UYNvlN4kSu1SLzKyB4a/Cjq4BofJ9w=";
   };
 
   buildInputs = [ rubyEnv.wrappedRuby ];
@@ -34,8 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Custom wordlist generator";
-    mainProgram = "cewl";
     homepage = "https://digi.ninja/projects/cewl.php/";
+    changelog = "https://github.com/digininja/CeWL/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    mainProgram = "cewl";
   };
 })
