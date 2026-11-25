From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] robotfindskitten: 2.8284271.702 -> 3.0000000.726
Date: Wed, 25 Nov 2026 04:10:06 +0000
Message-ID: <592810.patch.4c884c9d9f25@nixpkgs.nixlore.dev>
In-Reply-To: <592810@nixpkgs.nixlore.dev>
References: <592810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592810/commits/4c884c9d9f25ac64be1dd015ec0d9e267eb1208c
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now installs the nki file itself.

Assisted-by: Claude Code
---
 pkgs/by-name/ro/robotfindskitten/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ro/robotfindskitten/package.nix b/pkgs/by-name/ro/robotfindskitten/package.nix
index ccb60a9f613e..22c0581f5f98 100644
--- a/pkgs/by-name/ro/robotfindskitten/package.nix
+++ b/pkgs/by-name/ro/robotfindskitten/package.nix
@@ -6,17 +6,18 @@
   ncurses,
   pkg-config,
   texinfo,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "robotfindskitten";
-  version = "2.8284271.702";
+  version = "3.0000000.726";
 
   src = fetchFromGitHub {
     owner = "robotfindskitten";
     repo = "robotfindskitten";
-    rev = finalAttrs.version;
-    hash = "sha256-z6//Yfp3BtJAtUdY05m1eKVrTdH19MvK7LZOwX5S1CM=";
+    tag = finalAttrs.version;
+    hash = "sha256-N5mdO9RNVI+d7OCZzzGcPLVpWVqL43R8g82Hu9QnApU=";
   };
 
   outputs = [
@@ -39,13 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
     "execgamesdir=$(out)/bin"
   ];
 
-  postInstall = ''
-    install -Dm644 nki/vanilla.nki -t $out/share/games/robotfindskitten/
-  '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "-V";
 
   meta = {
     description = "Yet another zen simulation; A simple find-the-kitten game";
     homepage = "http://robotfindskitten.org/";
+    changelog = "https://github.com/robotfindskitten/robotfindskitten/blob/${finalAttrs.version}/NEWS";
     license = lib.licenses.gpl2Plus;
     mainProgram = "robotfindskitten";
     maintainers = with lib.maintainers; [ kamadorueda ];
