From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcpomatic: 2.18.50 -> 2.18.51
Date: Mon, 19 Oct 2026 01:27:57 +0000
Message-ID: <575812.patch.3b4051dd8771@nixpkgs.nixlore.dev>
In-Reply-To: <575812@nixpkgs.nixlore.dev>
References: <575812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575812/commits/3b4051dd877101cb1276bde1e1421aa2f324dd89
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dc/dcpomatic/leqm-nrt-libsndfile-linking.patch   | 12 ------------
 pkgs/by-name/dc/dcpomatic/leqm-nrt.nix               | 10 +++-------
 pkgs/by-name/dc/dcpomatic/libdcp.nix                 |  4 ++--
 pkgs/by-name/dc/dcpomatic/libsub.nix                 |  4 ++--
 pkgs/by-name/dc/dcpomatic/package.nix                |  4 ++--
 5 files changed, 9 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/by-name/dc/dcpomatic/leqm-nrt-libsndfile-linking.patch

diff --git a/pkgs/by-name/dc/dcpomatic/leqm-nrt-libsndfile-linking.patch b/pkgs/by-name/dc/dcpomatic/leqm-nrt-libsndfile-linking.patch
deleted file mode 100644
index 924eff5fa865..000000000000
--- a/pkgs/by-name/dc/dcpomatic/leqm-nrt-libsndfile-linking.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/wscript b/src/wscript
-index cbea215..62b0a06 100644
---- a/src/wscript
-+++ b/src/wscript
-@@ -6,6 +6,7 @@ def build(bld):
-     obj.source = 'leqm_nrt.cc'
- 
-     if bld.env.WITH_LIBSNDFILE:
-+        obj.uselib = 'SNDFILE'
-         obj = bld(features='cxx cxxprogram')
-         obj.name = 'leqm_nrt_cli'
-         obj.target = 'leqm_nrt'
diff --git a/pkgs/by-name/dc/dcpomatic/leqm-nrt.nix b/pkgs/by-name/dc/dcpomatic/leqm-nrt.nix
index 801325f05cbe..b0f281edbe90 100644
--- a/pkgs/by-name/dc/dcpomatic/leqm-nrt.nix
+++ b/pkgs/by-name/dc/dcpomatic/leqm-nrt.nix
@@ -11,18 +11,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "leqm-nrt";
-  version = "0.0.2";
+  version = "0.0.2-unstable-2026-08-23";
 
   src = fetchgit {
     url = "https://git.carlh.net/git/leqm-nrt";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-rynqxvh2FT03Fs5XOV5ZBLzB6lJlop793cMv0FB3s1g=";
+    rev = "3913040723f746c0b4a59cb55cd8a23030ea49a2";
+    hash = "sha256-TzQyUeGwaWJQtWEGtS8kN7CdbKT3MMpguB9WSvztX8c=";
   };
 
-  patches = [
-    ./leqm-nrt-libsndfile-linking.patch
-  ];
-
   nativeBuildInputs = [
     wafHook
     python3
diff --git a/pkgs/by-name/dc/dcpomatic/libdcp.nix b/pkgs/by-name/dc/dcpomatic/libdcp.nix
index 3ad357d2fdbf..3b006dd2993a 100644
--- a/pkgs/by-name/dc/dcpomatic/libdcp.nix
+++ b/pkgs/by-name/dc/dcpomatic/libdcp.nix
@@ -26,12 +26,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdcp";
-  version = "1.10.63";
+  version = "1.10.64";
 
   src = fetchgit {
     url = "https://git.carlh.net/git/libdcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nT9wSOY/OPNRxpjnp+wblx7Jbx/S0uP7lL68zBK4NFk=";
+    hash = "sha256-aqTdMp6mUZF0uGb86WprVlHm7G8QovdH6VIet0YYYH0=";
   };
 
   # for some reason the version is not set properly upstream
diff --git a/pkgs/by-name/dc/dcpomatic/libsub.nix b/pkgs/by-name/dc/dcpomatic/libsub.nix
index 76926e08e4d3..a8b9243a9f26 100644
--- a/pkgs/by-name/dc/dcpomatic/libsub.nix
+++ b/pkgs/by-name/dc/dcpomatic/libsub.nix
@@ -14,12 +14,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsub";
-  version = "1.6.64";
+  version = "1.6.65";
 
   src = fetchgit {
     url = "https://git.carlh.net/git/libsub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5umGV7qzh0iYkWbnnSVAtENhI9nIk+AE7pZHbDZuArk=";
+    hash = "sha256-XPpmEruRFTmJfKkAZ42zakuLa2yDsO9sb/OwoB2R6wo=";
   };
 
   # for some reason the version is not set properly upstream
diff --git a/pkgs/by-name/dc/dcpomatic/package.nix b/pkgs/by-name/dc/dcpomatic/package.nix
index b10d624172e0..cc7e615b8b1d 100644
--- a/pkgs/by-name/dc/dcpomatic/package.nix
+++ b/pkgs/by-name/dc/dcpomatic/package.nix
@@ -47,12 +47,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dcpomatic";
-  version = "2.18.50";
+  version = "2.18.51";
 
   src = fetchgit {
     url = "https://git.carlh.net/git/dcpomatic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qYzV8tXISGCYAzoJJDhx/xDZAS4HD8VwE3Z0CsCjIZs=";
+    hash = "sha256-BIUcNYq9m6on1nxPHLGEdjHVZLYN9fu6lqgeLqtdw38=";
   };
 
   nativeBuildInputs = [
