From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paraview: fix build with libc++ 22
Date: Wed, 25 Nov 2026 14:35:20 +0000
Message-ID: <593101.patch.c9a8568f7d9f@nixpkgs.nixlore.dev>
In-Reply-To: <593101@nixpkgs.nixlore.dev>
References: <593101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593101/commits/c9a8568f7d9f782cf8450ab1d0f58a3258ff3310
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pa/paraview/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pa/paraview/package.nix b/pkgs/by-name/pa/paraview/package.nix
index 6046db5170e9..f04be204c210 100644
--- a/pkgs/by-name/pa/paraview/package.nix
+++ b/pkgs/by-name/pa/paraview/package.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
     # https://gitlab.kitware.com/paraview/paraview/-/commit/930e016d
     substituteInPlace VTKExtensions/Core/vtkPVStringFormatter.cxx \
       --replace-fail "fmt::format(formattableString)" "fmt::format(fmt::runtime(formattableString))"
+
+    # std::vector<vtkStdString> needs the complete type with libc++ 22
+    substituteInPlace Utilities/VisItBridge/databases/readers/OpenFOAM/visit_vtkOpenFOAMReader.h \
+      --replace-fail "class vtkStdString;" "#include <vtkStdString.h>"
   '';
 
   nativeBuildInputs = [
