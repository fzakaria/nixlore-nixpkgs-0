From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mplhep: 0.4.1 -> 1.3.2
Date: Sat, 01 Aug 2026 11:28:29 +0000
Message-ID: <548048.patch.f65dd0cf71ce@nixpkgs.nixlore.dev>
In-Reply-To: <548048@nixpkgs.nixlore.dev>
References: <548048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548048/commits/f65dd0cf71ced41f57058b3bd132b3121babe70d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/mplhep/compare/v0.4.1...v1.3.2

Changelog: https://github.com/scikit-hep/mplhep/releases/tag/v1.3.2
---
 .../python-modules/mplhep/default.nix           | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/mplhep/default.nix b/pkgs/development/python-modules/mplhep/default.nix
index 7cd262c620b0..f46e121118af 100644
--- a/pkgs/development/python-modules/mplhep/default.nix
+++ b/pkgs/development/python-modules/mplhep/default.nix
@@ -11,11 +11,11 @@
   matplotlib,
   mplhep-data,
   numpy,
-  packaging,
   uhi,
 
   # tests
   hist,
+  pytest-benchmark,
   pytest-mock,
   pytest-mpl,
   pytestCheckHook,
@@ -23,16 +23,17 @@
   uproot,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mplhep";
-  version = "0.4.1";
+  version = "1.3.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "mplhep";
-    tag = "v${version}";
-    hash = "sha256-Sx/VR573Vhxfv043mVdMpu/v6Ukv/JrVXBlpbILqGsI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EqHAj23PylGS+VTSMK2B80TXXj8CYTyWfkDqmFTMhGo=";
   };
 
   build-system = [
@@ -44,12 +45,12 @@ buildPythonPackage rec {
     matplotlib
     mplhep-data
     numpy
-    packaging
     uhi
   ];
 
   nativeCheckInputs = [
     hist
+    pytest-benchmark
     pytest-mock
     pytest-mpl
     pytestCheckHook
@@ -67,8 +68,8 @@ buildPythonPackage rec {
   meta = {
     description = "Extended histogram plots on top of matplotlib and HEP compatible styling similar to current collaboration requirements (ROOT)";
     homepage = "https://github.com/scikit-hep/mplhep";
-    changelog = "https://github.com/scikit-hep/mplhep/releases/tag/${src.tag}";
+    changelog = "https://github.com/scikit-hep/mplhep/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ veprbl ];
   };
-}
+})
