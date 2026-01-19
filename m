From: "Egor Konovalov" <egor.konovalov@vmssoftware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] anki: only use wrapGAppsHook3 on Linux
Date: Mon, 19 Jan 2026 08:37:49 +0000
Message-ID: <481574.patch.a744349357d0@nixpkgs.nixlore.dev>
In-Reply-To: <481574@nixpkgs.nixlore.dev>
References: <481574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481574/commits/a744349357d0bd6376ba509d0237c278be565942
X-GitHub-Login: egorkonovalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index 3d5dbb46a7ab..1f9e370739d2 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -145,10 +145,10 @@ python3Packages.buildPythonApplication rec {
     writableTmpDirAsHomeHook
     yarn-berry_4.yarnBerryConfigHook
 
-    wrapGAppsHook3
     imagemagick
   ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin swift;
+  ++ lib.optional stdenv.hostPlatform.isDarwin swift
+  ++ lib.optional stdenv.hostPlatform.isLinux wrapGAppsHook3;
 
   buildInputs = [
     qt6.qtbase
@@ -174,7 +174,7 @@ python3Packages.buildPythonApplication rec {
 
   dontUseNinjaInstall = false;
   dontWrapQtApps = true;
-  dontWrapGApps = true;
+  dontWrapGApps = stdenv.hostPlatform.isLinux;
 
   env = {
     # Activate optimizations
