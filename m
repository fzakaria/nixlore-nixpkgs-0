From: "lelgenio" <lelgenio@lelgenio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] material-maker: 1.6 -> 1.7
Date: Wed, 15 Jul 2026 14:50:18 +0000
Message-ID: <542259.patch.5379109baf18@nixpkgs.nixlore.dev>
In-Reply-To: <542259@nixpkgs.nixlore.dev>
References: <542259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542259/commits/5379109baf185c6ffbff1b5bb8d795bb4b3df665
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/material-maker/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index 2fe3edc95452..557f54970743 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  godot_4_6,
+  godot_4_7,
   vulkan-headers,
   vulkan-loader,
   libx11,
@@ -15,19 +15,21 @@
   libxrender,
   nix-update-script,
 }:
-
+let
+  godot = godot_4_7;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "material-maker";
-  version = "1.6";
+  version = "1.7";
 
   src = fetchFromGitHub {
     owner = "RodZill4";
     repo = "material-maker";
     rev = finalAttrs.version;
-    hash = "sha256-jSbauK9eXoTW2xjZsipWcPs/8qmK8ztmT+doCgu8zrU=";
+    hash = "sha256-/oBAbdYNfIeNKnv1NGP05Nk5G8gov1yqRsG0jnFMW/Y=";
   };
 
-  nativeBuildInputs = [ godot_4_6 ];
+  nativeBuildInputs = [ godot ];
 
   buildInputs = [
     vulkan-headers
@@ -48,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     export HOME=$TMPDIR
     mkdir -p "$HOME/.local/share/godot"
-    ln -s "${godot_4_6.export-templates-bin}/share/godot/export_templates" "$HOME/.local/share/godot/export_templates"
+    ln -s "${godot.export-templates-bin}/share/godot/export_templates" "$HOME/.local/share/godot/export_templates"
 
     mkdir -vp build
     godot4 -v --headless --export-release 'Linux/X11' build/material-maker
