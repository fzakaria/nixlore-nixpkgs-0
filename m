From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fcast-receiver: cleanup
Date: Sat, 28 Nov 2026 14:25:00 +0000
Message-ID: <594584.patch.0e4ac61115ba@nixpkgs.nixlore.dev>
In-Reply-To: <594584@nixpkgs.nixlore.dev>
References: <594584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594584/commits/0e4ac61115bac615aca597951b1bdde2e58225dc
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcast-receiver/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fc/fcast-receiver/package.nix b/pkgs/by-name/fc/fcast-receiver/package.nix
index d650f8a5ebcb..bd12e1e1b213 100644
--- a/pkgs/by-name/fc/fcast-receiver/package.nix
+++ b/pkgs/by-name/fc/fcast-receiver/package.nix
@@ -9,7 +9,7 @@
   rsync,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "fcast-receiver";
   version = "2.2.4";
 
@@ -17,11 +17,11 @@ buildNpmPackage rec {
     domain = "gitlab.futo.org";
     owner = "videostreaming";
     repo = "fcast";
-    tag = "electron-v${version}";
+    tag = "electron-v${finalAttrs.version}";
     hash = "sha256-pbptK8LvdN2b/3SpRyTXKmMX9bN4mOmOiUsys67Syew=";
   };
 
-  sourceRoot = "${src.name}/receivers/electron";
+  sourceRoot = "${finalAttrs.src.name}/receivers/electron";
 
   makeCacheWritable = true;
 
@@ -55,7 +55,7 @@ buildNpmPackage rec {
   '';
 
   meta = {
-    description = "FCast Receiver, an open-source media streaming receiver";
+    description = "Open-source media streaming receiver";
     longDescription = ''
       FCast Receiver is a receiver for an open-source media streaming protocol, FCast, an alternative to Chromecast and AirPlay.
     '';
@@ -65,4 +65,4 @@ buildNpmPackage rec {
     mainProgram = "fcast-receiver";
     platforms = lib.platforms.linux;
   };
-}
+})
