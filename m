From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmd-server: fix darwin
Date: Sat, 16 May 2026 10:12:17 +0000
Message-ID: <520793.patch.17c5d16ed086@nixpkgs.nixlore.dev>
In-Reply-To: <520793@nixpkgs.nixlore.dev>
References: <520793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520793/commits/17c5d16ed086c54ec1d7ee58373a67ab5d762633
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by not copying ui files to `/build` (since it doesn't exist on that
platform), and instead copying them relative to `web`, before the build.
---
 pkgs/by-name/fm/fmd-server/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
index e5fad6c9ac32..5ed9b08dc0ab 100644
--- a/pkgs/by-name/fm/fmd-server/package.nix
+++ b/pkgs/by-name/fm/fmd-server/package.nix
@@ -35,6 +35,10 @@ buildGoModule (
 
     vendorHash = "sha256-cFIg9mOSQbrYHW4kg4aTeTaF+gy1jNpAlg8qepb81Jc=";
 
+    preBuild = ''
+      cp -r ${ui}/${ui.distRoot} web/
+    '';
+
     nativeInstallCheckInputs = [ versionCheckHook ];
     versionCheckProgramArg = "version";
 
@@ -74,10 +78,6 @@ buildGoModule (
       '';
     };
 
-    postUnpack = ''
-      cp -r ${ui}/${ui.distRoot} /build/source/web/
-    '';
-
     meta = {
       description = "Server to communicate with the FindMyDevice app and save the latest (encrypted) location";
       homepage = "https://fmd-foss.org/";
