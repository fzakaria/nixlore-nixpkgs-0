From: "lelgenio" <lelgenio@lelgenio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] material-maker: 1.5 -> 1.6
Date: Sun, 08 Feb 2026 15:30:50 +0000
Message-ID: <488370.patch.697437a88bde@nixpkgs.nixlore.dev>
In-Reply-To: <488370@nixpkgs.nixlore.dev>
References: <488370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488370/commits/697437a88bdee668ff75150ae250eddca4d07f3d
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/material-maker/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index 9aadad833c1a..9341464b084c 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  godot_4_5,
+  godot_4_6,
   vulkan-headers,
   vulkan-loader,
   libx11,
@@ -18,16 +18,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "material-maker";
-  version = "1.5";
+  version = "1.6";
 
   src = fetchFromGitHub {
     owner = "RodZill4";
     repo = "material-maker";
     rev = finalAttrs.version;
-    hash = "sha256-BnXkEma3J7myF115zMv/VAGtwbbt1asqLUVvRCvrGG8=";
+    hash = "sha256-jSbauK9eXoTW2xjZsipWcPs/8qmK8ztmT+doCgu8zrU=";
   };
 
-  nativeBuildInputs = [ godot_4_5 ];
+  nativeBuildInputs = [ godot_4_6 ];
 
   buildInputs = [
     vulkan-headers
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preBuild
 
     export HOME=$TMPDIR
+    mkdir -p "$HOME/.local/share/godot"
+    ln -s "${godot_4_6.export-templates-bin}/share/godot/export_templates" "$HOME/.local/share/godot/export_templates"
 
     mkdir -vp build
     godot4 -v --headless --export-release 'Linux/X11' build/material-maker
