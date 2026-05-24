From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate-panel-with-applets: re-enable man output
Date: Sun, 24 May 2026 12:54:19 +0000
Message-ID: <523612.patch.1daeb43ea555@nixpkgs.nixlore.dev>
In-Reply-To: <523612@nixpkgs.nixlore.dev>
References: <523612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523612/commits/1daeb43ea555600ccc024e6a1a4e12fbd209cbe9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 72a37f984c0417d8a741e50decd9f44aeca58c74.
Requires https://github.com/NixOS/nixpkgs/pull/511330 .
---
 .../ma/mate-panel-with-applets/package.nix        | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ma/mate-panel-with-applets/package.nix b/pkgs/by-name/ma/mate-panel-with-applets/package.nix
index a3a52ced0d43..e5d5031ff9c9 100644
--- a/pkgs/by-name/ma/mate-panel-with-applets/package.nix
+++ b/pkgs/by-name/ma/mate-panel-with-applets/package.nix
@@ -34,12 +34,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "${mate-panel.pname}-with-applets";
-  inherit (mate-panel) version;
+  inherit (mate-panel) version outputs;
 
   src = null;
 
   paths = [
-    mate-panel
+    mate-panel.out
+    mate-panel.man
   ]
   ++ selectedApplets;
 
@@ -84,13 +85,5 @@ stdenv.mkDerivation {
 
   __structuredAttrs = true;
 
-  meta = {
-    inherit (mate-panel.meta)
-      description
-      homepage
-      license
-      teams
-      platforms
-      ;
-  };
+  inherit (mate-panel) meta;
 }
