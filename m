From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] music-assistant: remove hexa from maintainers
Date: Mon, 28 Sep 2026 15:35:04 +0000
Message-ID: <567915.patch.c4be7bfc873c@nixpkgs.nixlore.dev>
In-Reply-To: <567915@nixpkgs.nixlore.dev>
References: <567915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567915/commits/c4be7bfc873c8672a74e33483a7320b07ab98031
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes various music-assistant dependencies.

I have never been satisified with music-assistant in production and the
recent upstream and downstream churn has been too much for me.
---
 nixos/tests/music-assistant.nix                               | 4 ++--
 pkgs/by-name/mu/music-assistant/package.nix                   | 4 +---
 pkgs/development/python-modules/aiojellyfin/default.nix       | 2 +-
 .../python-modules/bgutil-ytdlp-pot-provider/default.nix      | 2 +-
 pkgs/development/python-modules/duration-parser/default.nix   | 2 +-
 pkgs/development/python-modules/py-opensonic/default.nix      | 2 +-
 pkgs/development/python-modules/python-mpd2/default.nix       | 1 -
 pkgs/development/python-modules/soxr/default.nix              | 2 +-
 8 files changed, 8 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/music-assistant.nix b/nixos/tests/music-assistant.nix
index b307e97d6db2..775768355842 100644
--- a/nixos/tests/music-assistant.nix
+++ b/nixos/tests/music-assistant.nix
@@ -1,11 +1,11 @@
 {
-  lib,
+  pkgs,
   ...
 }:
 
 {
   name = "music-assistant";
-  meta.maintainers = with lib.maintainers; [ hexa ];
+  meta = { inherit (pkgs.music-assistant.meta) maintainers; };
 
   containers.machine = {
     services.music-assistant = {
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 3223be4b2999..3eb8225d6609 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -347,9 +347,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     '';
     homepage = "https://github.com/music-assistant/server";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      hexa
-    ];
+    maintainers = [ ];
     mainProgram = "mass";
   };
 })
diff --git a/pkgs/development/python-modules/aiojellyfin/default.nix b/pkgs/development/python-modules/aiojellyfin/default.nix
index 1642706cccdc..3539e21d24da 100644
--- a/pkgs/development/python-modules/aiojellyfin/default.nix
+++ b/pkgs/development/python-modules/aiojellyfin/default.nix
@@ -48,6 +48,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Jc2k/aiojellyfin";
     changelog = "https://github.com/Jc2k/aiojellyfin/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ hexa ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix b/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
index 1f08f03a4cbf..4096dbcadf3e 100644
--- a/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
+++ b/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
@@ -80,7 +80,7 @@ buildPythonPackage rec {
     description = "Proof-of-origin token provider plugin for yt-dlp";
     homepage = "https://github.com/Brainicism/bgutil-ytdlp-pot-provider";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ hexa ];
+    maintainers = [ ];
     mainProgram = "bgutil-ytdlp-pot-provider";
   };
 }
diff --git a/pkgs/development/python-modules/duration-parser/default.nix b/pkgs/development/python-modules/duration-parser/default.nix
index 506c3581df11..ca8790bc1694 100644
--- a/pkgs/development/python-modules/duration-parser/default.nix
+++ b/pkgs/development/python-modules/duration-parser/default.nix
@@ -34,6 +34,6 @@ buildPythonPackage rec {
     description = "Minimal duration parser written in python";
     homepage = "https://github.com/adriansahlman/duration-parser";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hexa ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/py-opensonic/default.nix b/pkgs/development/python-modules/py-opensonic/default.nix
index e725257dd9f7..16487cc42e4b 100644
--- a/pkgs/development/python-modules/py-opensonic/default.nix
+++ b/pkgs/development/python-modules/py-opensonic/default.nix
@@ -46,6 +46,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/khers/py-opensonic";
     changelog = "https://github.com/khers/py-opensonic/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ hexa ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/python-mpd2/default.nix b/pkgs/development/python-modules/python-mpd2/default.nix
index 09bd308fd74c..463f5729155d 100644
--- a/pkgs/development/python-modules/python-mpd2/default.nix
+++ b/pkgs/development/python-modules/python-mpd2/default.nix
@@ -34,7 +34,6 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [
       mic92
-      hexa
     ];
   };
 })
diff --git a/pkgs/development/python-modules/soxr/default.nix b/pkgs/development/python-modules/soxr/default.nix
index d4343e3bfa5a..bdcacac983df 100644
--- a/pkgs/development/python-modules/soxr/default.nix
+++ b/pkgs/development/python-modules/soxr/default.nix
@@ -66,6 +66,6 @@ buildPythonPackage rec {
     description = "High quality, one-dimensional sample-rate conversion library";
     homepage = "https://github.com/dofuuz/python-soxr/tree/main";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ hexa ];
+    maintainers = [ ];
   };
 }
