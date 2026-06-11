From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deluge: switch to finalAttrs, use strictDeps and structuredAttrs
Date: Thu, 11 Jun 2026 15:42:21 +0000
Message-ID: <530768.patch.2b96f039797a@nixpkgs.nixlore.dev>
In-Reply-To: <530768@nixpkgs.nixlore.dev>
References: <530768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530768/commits/2b96f039797a713c5c901a9cbeb681ad75aeb598
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/applications/networking/p2p/deluge/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index 61cf8e96cfab..471b1ed8f77a 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -20,13 +20,16 @@ let
 
   generic =
     { pname, withGUI }:
-    pypkgs.buildPythonPackage rec {
+    pypkgs.buildPythonPackage (finalAttrs: {
       inherit pname;
       version = "2.2.0";
       format = "setuptools";
 
+      strictDeps = true;
+      __structuredAttrs = true;
+
       src = fetchurl {
-        url = "http://download.deluge-torrent.org/source/${lib.versions.majorMinor version}/deluge-${version}.tar.xz";
+        url = "http://download.deluge-torrent.org/source/${lib.versions.majorMinor finalAttrs.version}/deluge-${finalAttrs.version}.tar.xz";
         hash = "sha256-ubonK1ukKq8caU5sKWKKuBbMGnAKN7rAiqy1JXFgas0=";
       };
 
@@ -114,7 +117,7 @@ let
         maintainers = with lib.maintainers; [ a-peirogon ];
         platforms = lib.platforms.all;
       };
-    };
+    });
 
 in
 rec {
