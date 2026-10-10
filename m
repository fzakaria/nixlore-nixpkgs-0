From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] orca-slicer: fix build with wxwidgets 3.3.4
Date: Sat, 10 Oct 2026 20:03:15 +0000
Message-ID: <572584.patch.4361ae4eb482@nixpkgs.nixlore.dev>
In-Reply-To: <572584@nixpkgs.nixlore.dev>
References: <572584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572584/commits/4361ae4eb4822ff93df3b4f51eca876f65569a51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-slicer/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 3137dadd4922..78895aefdedf 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -186,6 +186,12 @@ clangStdenv.mkDerivation (finalAttrs: {
     sed -i 's|nlopt_cxx|nlopt|g' cmake/modules/FindNLopt.cmake
     sed -i 's|"libnoise/noise.h"|"noise/noise.h"|' src/libslic3r/PerimeterGenerator.cpp
     sed -i 's|"libnoise/noise.h"|"noise/noise.h"|' src/libslic3r/Feature/FuzzySkin/FuzzySkin.cpp
+  ''
+  # Fix build with wxWidgets 3.3.4
+  # https://github.com/OrcaSlicer/OrcaSlicer/pull/16370
+  + ''
+    substituteInPlace src/slic3r/GUI/GUI_ObjectTable.cpp \
+      --replace-fail "wxGridCellChoiceEditor::OnComboCloseUp(evt)" "wxGridCellChoiceEditor::DismissEditor()"
   '';
 
   cmakeFlags = [
