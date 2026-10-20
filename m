From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nextcloud-whiteboard-server: switch to finalAttrs, add updateScript
Date: Tue, 20 Oct 2026 21:09:18 +0000
Message-ID: <576552.patch.4cdc67feb5da@nixpkgs.nixlore.dev>
In-Reply-To: <576552@nixpkgs.nixlore.dev>
References: <576552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576552/commits/4cdc67feb5da79bf31471789016a14be37c2d1b6
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix b/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
index ae2a1842615a..311f0db26a6f 100644
--- a/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
+++ b/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
@@ -5,15 +5,16 @@
   stdenv,
   makeWrapper,
   nodejs,
+  nix-update-script,
 }:
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "nextcloud-whiteboard-server";
   version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "nextcloud";
     repo = "whiteboard";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-fk+BiQ6jM/SvBioz56WHIhWGErgroCvagQq6/vMWCyk=";
   };
 
@@ -26,6 +27,8 @@ buildNpmPackage rec {
       --add-flags "$out/lib/node_modules/whiteboard/websocket_server/main.js"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Backend server for the Nextcloud Whiteboard app";
     homepage = "https://apps.nextcloud.com/apps/whiteboard";
@@ -33,4 +36,4 @@ buildNpmPackage rec {
     maintainers = [ lib.maintainers.onny ];
     mainProgram = "nextcloud-whiteboard-server";
   };
-}
+})
