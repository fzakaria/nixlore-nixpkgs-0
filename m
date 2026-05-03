From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtcreator: Fix wrapper for Gnome environments
Date: Sun, 03 May 2026 03:51:57 +0000
Message-ID: <516030.patch.c895a65e0f21@nixpkgs.nixlore.dev>
In-Reply-To: <516030@nixpkgs.nixlore.dev>
References: <516030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516030/commits/c895a65e0f218b8f0d4827c7e95e512803380d76
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Gnome, QT Creator crashes with the following error:

(qtcreator:8838): GLib-GIO-ERROR **: 08:21:17.348: Settings schema 'org.gtk.Settings.FileChooser' is not installed.

Fix the wrapper hooks and include the Gnome wrapper args.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/qt/qtcreator/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/qt/qtcreator/package.nix b/pkgs/by-name/qt/qtcreator/package.nix
index 1eb30a7702cc..1318986ee0af 100644
--- a/pkgs/by-name/qt/qtcreator/package.nix
+++ b/pkgs/by-name/qt/qtcreator/package.nix
@@ -18,6 +18,7 @@
   perf,
   callPackage,
   buildGoModule,
+  wrapGAppsHook3,
 }:
 let
   pname = "qtcreator";
@@ -48,6 +49,7 @@ stdenv'.mkDerivation {
     python3
     ninja
     go
+    wrapGAppsHook3
   ];
 
   buildInputs = [
@@ -98,6 +100,8 @@ stdenv'.mkDerivation {
     cp -r --reflink=auto ${goModules} src/libs/gocmdbridge/server/vendor
   '';
 
+  dontWrapGApps = true;
+
   qtWrapperArgs = [
     "--set-default PERFPROFILER_PARSER_FILEPATH ${lib.getBin perf}/bin"
   ];
@@ -109,6 +113,10 @@ stdenv'.mkDerivation {
     cmake --install . --prefix "''${!outputDev}" --component Devel
   '';
 
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   # Remove prefix from the QtC config to make sane output path for 3rd-party plug-ins.
   postFixup = ''
     substituteInPlace ''${!outputDev}/lib/cmake/QtCreator/QtCreatorConfig.cmake --replace "$out/" ""
