From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: remove thumbnailer absolute path patch
Date: Fri, 17 Jul 2026 04:34:30 +0000
Message-ID: <542809.patch.7452b6fd8be2@nixpkgs.nixlore.dev>
In-Reply-To: <542809@nixpkgs.nixlore.dev>
References: <542809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542809/commits/7452b6fd8be21c92ddd5bcd5e7cb06bd982affdd
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #542724
---
 pkgs/by-name/fr/freecad/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index e187dddf8deb..9c8a86bad1c4 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -138,12 +138,6 @@ freecad-utils.makeCustomizable (
         "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
       ];
 
-    postInstall = ''
-      substituteInPlace $out/share/thumbnailers/FreeCAD.thumbnailer \
-        --replace-fail "TryExec=freecad-thumbnailer" "TryExec=$out/bin/freecad-thumbnailer" \
-        --replace-fail "Exec=freecad-thumbnailer" "Exec=$out/bin/freecad-thumbnailer"
-    '';
-
     postFixup = ''
       mv $out/share/doc $out
       ln -s $out/doc $out/share/doc
