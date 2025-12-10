From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] paraview: fix build against qt-6.10.1
Date: Wed, 10 Dec 2025 00:54:38 +0000
Message-ID: <469452.patch.22b0c2415654@nixpkgs.nixlore.dev>
In-Reply-To: <469452@nixpkgs.nixlore.dev>
References: <469452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469452/commits/22b0c2415654795d7495d558673cd1f0a7a488f8
X-GitHub-Login: lafoush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ece0f4ee067dac992b7d455607e50e45b2831311)
---
 pkgs/by-name/pa/paraview/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paraview/package.nix b/pkgs/by-name/pa/paraview/package.nix
index d63ab290d7b5..d777225a7143 100644
--- a/pkgs/by-name/pa/paraview/package.nix
+++ b/pkgs/by-name/pa/paraview/package.nix
@@ -31,12 +31,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XlasevXpJbPP0/q4JHCTPLq8fo/ah+FK9k+ZXWBk6wY=";
   };
 
-  # When building paraview with external vtk, we can not infer resource_dir
-  # from the path of vtk's libraries. Thus hardcoding the resource_dir.
-  # See https://gitlab.kitware.com/paraview/paraview/-/issues/23043.
   postPatch = ''
+    # When building paraview with external vtk, we can not infer resource_dir
+    # from the path of vtk's libraries. Thus hardcoding the resource_dir.
+    # See https://gitlab.kitware.com/paraview/paraview/-/issues/23043.
     substituteInPlace Remoting/Core/vtkPVFileInformation.cxx \
       --replace-fail "return resource_dir;" "return \"$out/share/paraview\";"
+
+    # fix build against qt-6.10.1
+    substituteInPlace Qt/Core/{pqFlatTreeViewEventTranslator,pqQVTKWidgetEventTranslator}.cxx \
+      ThirdParty/QtTesting/vtkqttesting/{pqAbstractItemViewEventTranslator,pqBasicWidgetEventTranslator}.cxx \
+      --replace-fail "mouseEvent->buttons()" "static_cast<int>(mouseEvent->buttons())" \
+      --replace-fail "mouseEvent->modifiers()" "static_cast<int>(mouseEvent->modifiers())"
   '';
 
   nativeBuildInputs = [
