From: "QS" <kaersagen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] freecad: fix crash on GNOME/Wayland when opening/saving files by adding GSettings schemas to XDG_DATA_DIRS
Date: Wed, 22 Jul 2026 18:48:39 +0000
Message-ID: <544639.patch.c579b9d08e1f@nixpkgs.nixlore.dev>
In-Reply-To: <544639@nixpkgs.nixlore.dev>
References: <544639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544639/commits/c579b9d08e1f4a87d87e5968fcc6226b2a60a637
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b7ff1e07e61cc7c85551db3ac06b7880fa028aa)
---
 pkgs/by-name/fr/freecad/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 84ea9b6761bd..be6ac17a6033 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -30,6 +30,8 @@
   nix-update-script,
   gmsh,
   which,
+  gtk3,
+  gsettings-desktop-schemas,
 }:
 let
   pythonDeps = with python3Packages; [
@@ -127,6 +129,7 @@ freecad-utils.makeCustomizable (
         "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
         "--prefix PATH : ${binPath}"
         "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
+        "--prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}"
       ];
 
     postFixup = ''
