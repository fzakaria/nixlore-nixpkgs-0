From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] szurubooru: 2.5-unstable-2025-02-11 -> 2.5-unstable-2025-07-19
Date: Wed, 23 Jul 2025 18:17:47 +0000
Message-ID: <427826.patch.95a8edc1960b@nixpkgs.nixlore.dev>
In-Reply-To: <427826@nixpkgs.nixlore.dev>
References: <427826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427826/commits/95a8edc1960b403ff529f8fd844aeaf0992dca1d
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix python3.13 related issue with cgi
---
 pkgs/servers/web-apps/szurubooru/default.nix | 6 +++---
 pkgs/servers/web-apps/szurubooru/server.nix  | 1 +
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/szurubooru/default.nix b/pkgs/servers/web-apps/szurubooru/default.nix
index 67d7b57aa20f..d2c5339b245f 100644
--- a/pkgs/servers/web-apps/szurubooru/default.nix
+++ b/pkgs/servers/web-apps/szurubooru/default.nix
@@ -5,12 +5,12 @@
 }:
 
 let
-  version = "2.5-unstable-2025-02-11";
+  version = "2.5-unstable-2025-07-19";
   src = fetchFromGitHub {
     owner = "rr-";
     repo = "szurubooru";
-    rev = "376f687c386f65522b2f65e98b998b21af26ee29";
-    hash = "sha256-4w1iOYp+CVg60dYxRilj08D4Hle6R9Y0v+Nd3fws1Zc=";
+    rev = "5a0f8867f3af1556d82c1ad7e29977903300c2dd";
+    hash = "sha256-ihocmBS4h23bb4ZRhHEXvnHiNfRMPdUe94B5K9bi2E4=";
   };
 in
 
diff --git a/pkgs/servers/web-apps/szurubooru/server.nix b/pkgs/servers/web-apps/szurubooru/server.nix
index 0d5a7b65e257..3c8a95818b4e 100644
--- a/pkgs/servers/web-apps/szurubooru/server.nix
+++ b/pkgs/servers/web-apps/szurubooru/server.nix
@@ -56,6 +56,7 @@ python.pkgs.buildPythonApplication {
     certifi
     coloredlogs
     heif-image-plugin
+    legacy-cgi
     numpy
     pillow-avif-plugin
     pillow
