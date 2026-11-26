From: "TheKK" <thumbd03803@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.itk: fix build with swig >= 4.5.0
Date: Thu, 26 Nov 2026 06:05:07 +0000
Message-ID: <593451.patch.08d5a96872fe@nixpkgs.nixlore.dev>
In-Reply-To: <593451@nixpkgs.nixlore.dev>
References: <593451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593451/commits/08d5a96872fe5b30d4bae5bbe7805fd148005964
X-GitHub-Login: TheKK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/itk/generic.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
index b053eeee5828..209ba1e4e0e8 100644
--- a/pkgs/development/libraries/itk/generic.nix
+++ b/pkgs/development/libraries/itk/generic.nix
@@ -106,6 +106,23 @@ stdenv.mkDerivation {
         '#include "itkSingletonMacro.h"' \
         '#include "itkSingletonMacro.h"
         #include <cstdint>'
+  ''
+  # swig v4.5.0 removed these Python 2 API macros, but upstream hasn't updated their code yet
+  # see https://github.com/InsightSoftwareConsortium/ITK/issues/7238
+  + lib.optionalString enablePython ''
+    substituteInPlace Wrapping/Generators/Python/PyBase/pyBase.i \
+      --replace-fail "PyInt_Check" "PyLong_Check" \
+      --replace-fail "PyInt_AsLong" "PyLong_AsLong" \
+      --replace-fail "PyInt_FromLong" "PyLong_FromLong"
+
+    substituteInPlace ./Modules/Bridge/NumPy/include/itkPyBuffer.hxx \
+      --replace-fail "PyInt_AsLong" "PyLong_AsLong"
+
+    substituteInPlace ./Modules/Bridge/NumPy/include/itkPyVectorContainer.hxx  \
+      --replace-fail "PyInt_AsLong" "PyLong_AsLong"
+
+    substituteInPlace ./Modules/Bridge/NumPy/include/itkPyVnl.hxx \
+      --replace-fail "PyInt_AsLong" "PyLong_AsLong"
   '';
 
   cmakeFlags = [
