From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jet-pilot: use finalAttrs
Date: Thu, 19 Nov 2026 20:58:50 +0000
Message-ID: <590597.patch.365a56104eee@nixpkgs.nixlore.dev>
In-Reply-To: <590597@nixpkgs.nixlore.dev>
References: <590597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590597/commits/365a56104eeeec7959aee7302d91033d4b1e21d4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jet-pilot/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/je/jet-pilot/package.nix b/pkgs/by-name/je/jet-pilot/package.nix
index 3d6e4f4de84b..3d763b84d4f6 100644
--- a/pkgs/by-name/je/jet-pilot/package.nix
+++ b/pkgs/by-name/je/jet-pilot/package.nix
@@ -4,17 +4,15 @@
   appimageTools,
 }:
 
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "jet-pilot";
   version = "2.3.1";
 
   src = fetchurl {
-    url = "https://github.com/unxsist/jet-pilot/releases/download/v${version}/JET.Pilot_${version}_amd64.AppImage";
+    url = "https://github.com/unxsist/jet-pilot/releases/download/v${finalAttrs.version}/JET.Pilot_${finalAttrs.version}_amd64.AppImage";
     hash = "sha256-LK1oxxlM/5j95pHyxIRXsM5LDxC2mSUdrfGhp85aw08=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-
   meta = {
     description = "Open-source Kubernetes desktop client that focuses on less clutter, speed and good looks";
     homepage = "https://jet-pilot.app/";
@@ -24,4 +22,4 @@ appimageTools.wrapType2 rec {
     maintainers = with lib.maintainers; [ kashw2 ];
     mainProgram = "jet-pilot";
   };
-}
+})
