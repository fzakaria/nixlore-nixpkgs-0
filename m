From: "EKHH" <90589480+EKHH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texstudio: add wrapGAppsHook
Date: Fri, 07 Aug 2026 01:51:00 +0000
Message-ID: <550069.patch.e5175240911f@nixpkgs.nixlore.dev>
In-Reply-To: <550069@nixpkgs.nixlore.dev>
References: <550069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550069/commits/e5175240911fe0c74ca15c2f87cb30803aba80ee
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix crashes when attempting to open any file dialog (Settings schema 'org.gtk.Settings.FileChooser' is not installed).
---
 pkgs/by-name/te/texstudio/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/texstudio/package.nix b/pkgs/by-name/te/texstudio/package.nix
index 42a19d66e050..617bf3e8de59 100644
--- a/pkgs/by-name/te/texstudio/package.nix
+++ b/pkgs/by-name/te/texstudio/package.nix
@@ -8,6 +8,7 @@
   qt6Packages,
   hunspell,
   zlib,
+  wrapGAppsHook3,
   pkg-config,
 }:
 
@@ -25,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     qt6.wrapQtAppsHook
+    wrapGAppsHook3
     pkg-config
   ];
   buildInputs = [
