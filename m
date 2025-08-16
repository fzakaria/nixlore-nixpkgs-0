From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] freecad: fix build with vtk 9.5
Date: Sat, 16 Aug 2025 22:02:22 +0000
Message-ID: <434327.patch.f2f4c2f98af6@nixpkgs.nixlore.dev>
In-Reply-To: <434327@nixpkgs.nixlore.dev>
References: <434327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434327/commits/f2f4c2f98af6e5cc934f55b6b348aba241d44252
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 51fb016f9d7096334a7f1a6a007c94c7746aca8e)
---
 pkgs/by-name/fr/freecad/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 62aa3685e367..215101d9a4c6 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -147,6 +147,11 @@ freecad-utils.makeCustomizable (
         url = "https://github.com/FreeCAD/FreeCAD/commit/8e04c0a3dd9435df0c2dec813b17d02f7b723b19.patch?full_index=1";
         hash = "sha256-H6WbJFTY5/IqEdoi5N+7D4A6pVAmZR4D+SqDglwS18c=";
       })
+      # https://github.com/FreeCAD/FreeCAD/pull/22221
+      (fetchpatch {
+        url = "https://github.com/FreeCAD/FreeCAD/commit/3d2b7dc9c7ac898b30fe469b7cbd424ed1bca0a2.patch?full_index=1";
+        hash = "sha256-XCQdv/+dYdJ/ptA2VKrD63qYILyaP276ISMkmWLtT30=";
+      })
     ];
 
     cmakeFlags = [
