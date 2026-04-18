From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate-panel-with-applets: Disable man output
Date: Sat, 18 Apr 2026 14:31:58 +0000
Message-ID: <511162.patch.72a37f984c04@nixpkgs.nixlore.dev>
In-Reply-To: <511162@nixpkgs.nixlore.dev>
References: <511162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511162/commits/72a37f984c0417d8a741e50decd9f44aeca58c74
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes nixosTests.mate, see PR 502698.
---
 .../ma/mate-panel-with-applets/package.nix        | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mate-panel-with-applets/package.nix b/pkgs/by-name/ma/mate-panel-with-applets/package.nix
index b782364e3a79..438e55635153 100644
--- a/pkgs/by-name/ma/mate-panel-with-applets/package.nix
+++ b/pkgs/by-name/ma/mate-panel-with-applets/package.nix
@@ -34,13 +34,12 @@ let
 in
 stdenv.mkDerivation {
   pname = "${mate-panel.pname}-with-applets";
-  inherit (mate-panel) version outputs;
+  inherit (mate-panel) version;
 
   src = null;
 
   paths = [
-    mate-panel.out
-    mate-panel.man
+    mate-panel
   ]
   ++ selectedApplets;
 
@@ -85,5 +84,13 @@ stdenv.mkDerivation {
 
   __structuredAttrs = true;
 
-  inherit (mate-panel) meta;
+  meta = {
+    inherit (mate-panel.meta)
+      description
+      homepage
+      license
+      teams
+      platforms
+      ;
+  };
 }
