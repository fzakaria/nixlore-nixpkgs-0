From: "lelgenio" <lelgenio@lelgenio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] material-maker: 1.3 -> 1.5
Date: Sun, 08 Feb 2026 15:30:49 +0000
Message-ID: <488370.patch.519be18d9af7@nixpkgs.nixlore.dev>
In-Reply-To: <488370@nixpkgs.nixlore.dev>
References: <488370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488370/commits/519be18d9af75ae6a51b36f6afc8aaa3513d1a7a
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/material-maker/package.nix | 27 ++++++++--------------
 1 file changed, 9 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index aea2a41e93c2..9aadad833c1a 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -2,9 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  godot3-headless,
-  godot3-export-templates,
-  libglvnd,
+  godot_4_5,
+  vulkan-headers,
+  vulkan-loader,
   libx11,
   libxcursor,
   libxext,
@@ -18,19 +18,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "material-maker";
-  version = "1.3";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner = "RodZill4";
     repo = "material-maker";
     rev = finalAttrs.version;
-    hash = "sha256-vyagu7xL4ITt+xyoYyCcF8qq6L9sR6Ltdl6NwfrbZdA=";
+    hash = "sha256-BnXkEma3J7myF115zMv/VAGtwbbt1asqLUVvRCvrGG8=";
   };
 
-  nativeBuildInputs = [ godot3-headless ];
+  nativeBuildInputs = [ godot_4_5 ];
 
   buildInputs = [
-    libglvnd
+    vulkan-headers
+    vulkan-loader
 
     libxinerama
     libxcursor
@@ -47,18 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     export HOME=$TMPDIR
 
-    # Link the export-templates to the expected location. The --export commands
-    # expects the template-file at .../templates/{godot-version}.stable/linux_x11_64_release
-    mkdir -p $HOME/.local/share/godot
-    ln -s ${godot3-export-templates}/share/godot/templates $HOME/.local/share/godot
-
-    # Don't use the included export template, which might use a mismatched version of godot.
-    rm ./material_maker/misc/linux/godot.x11.opt.64
-    substituteInPlace ./export_presets.cfg \
-      --replace-fail '"material_maker/misc/linux/godot.x11.opt.64"' '""'
-
     mkdir -vp build
-    godot3-headless -v --export 'Linux/X11' build/material-maker
+    godot4 -v --headless --export-release 'Linux/X11' build/material-maker
 
     runHook postBuild
   '';
