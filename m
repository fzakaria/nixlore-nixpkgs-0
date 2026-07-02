From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vtk_9_6: propagate libxcursor
Date: Thu, 02 Jul 2026 08:16:06 +0000
Message-ID: <537721.patch.94cccf0fcd83@nixpkgs.nixlore.dev>
In-Reply-To: <537721@nixpkgs.nixlore.dev>
References: <537721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537721/commits/94cccf0fcd834b3c38a5eb6dca40201ef1a85c40
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libxcursor is publicly referenced in vtkX11Functions.h.
See also https://github.com/NixOS/nixpkgs/pull/501661#issuecomment-4102231881.
---
 pkgs/development/libraries/vtk/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index b09439d68196..0028af291ca3 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -218,6 +218,9 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     gl2ps
   ]
+  ++ lib.optionals ((lib.versionAtLeast finalAttrs.version "9.6.0") && stdenv.hostPlatform.isLinux) [
+    libxcursor
+  ]
   ++ lib.optionals withQt6 [ qt6.qttools ]
   # create meta package providing dist-info for python3Pacakges.vtk that common cmake build does not do
   ++ lib.optionals pythonSupport [
