From: "tylerstyle" <tylerstyle.de@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iamb: install bundled themes
Date: Sun, 25 Oct 2026 14:24:51 +0000
Message-ID: <578820.patch.b35c4db5c483@nixpkgs.nixlore.dev>
In-Reply-To: <578820@nixpkgs.nixlore.dev>
References: <578820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578820/commits/b35c4db5c483e324f3d7a5cdcfe8b6b7ecfb62da
X-GitHub-Login: tylerstyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since v0.0.13, iamb ships themes that it looks up in
$XDG_DATA_DIRS/iamb/themes. Install them as listed in upstream's
PACKAGING.md so that `:theme` and the `theme` option can use them.

Nothing puts $out/share on XDG_DATA_DIRS in nix-shell, on macOS or in
NixOS profiles (share/iamb is not in environment.pathsToLink), so the
wrapper appends it.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/ia/iamb/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ia/iamb/package.nix b/pkgs/by-name/ia/iamb/package.nix
index ff3697e1f7c1..280f235aaec0 100644
--- a/pkgs/by-name/ia/iamb/package.nix
+++ b/pkgs/by-name/ia/iamb/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  makeWrapper,
   versionCheckHook,
   nix-update-script,
 }:
@@ -24,6 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+    makeWrapper
   ];
 
   postInstall = ''
@@ -31,6 +33,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -D $src/docs/iamb.svg -t $out/share/icons/hicolor/scalable/apps
     install -D $src/docs/iamb.metainfo.xml $out/share/appdata/chat.iamb.iamb.appdata.xml
     install -D $src/iamb.desktop -t $out/share/applications
+    install -Dm644 $src/themes/*.toml -t $out/share/iamb/themes
+
+    # iamb finds its themes only in $XDG_DATA_DIRS/iamb/themes, and neither nix-shell,
+    # macOS nor NixOS profiles (share/iamb is not in pathsToLink) put them there
+    wrapProgram $out/bin/iamb --suffix XDG_DATA_DIRS : $out/share
   '';
 
   nativeInstallCheckInputs = [
