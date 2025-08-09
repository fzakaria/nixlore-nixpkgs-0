From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.intensity-normalization: 2.2.4 -> 3.0.1
Date: Sat, 09 Aug 2025 14:21:21 +0000
Message-ID: <432274.patch.0db50dcdfe54@nixpkgs.nixlore.dev>
In-Reply-To: <432274@nixpkgs.nixlore.dev>
References: <432274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432274/commits/0db50dcdfe54b5857a4027d0419318fe09e4a198
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../intensity-normalization/default.nix       | 53 ++++++++-----------
 1 file changed, 21 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/python-modules/intensity-normalization/default.nix b/pkgs/development/python-modules/intensity-normalization/default.nix
index e0beea29d83f..686d27bfe575 100644
--- a/pkgs/development/python-modules/intensity-normalization/default.nix
+++ b/pkgs/development/python-modules/intensity-normalization/default.nix
@@ -4,67 +4,56 @@
   fetchPypi,
   pythonOlder,
   pytestCheckHook,
-  matplotlib,
+  pytest-cov-stub,
+  hatchling,
   nibabel,
   numpy,
-  pydicom,
-  pymedio,
   scikit-fuzzy,
-  scikit-image,
-  scikit-learn,
   scipy,
-  simpleitk,
-  statsmodels,
 }:
 
 buildPythonPackage rec {
   pname = "intensity-normalization";
-  version = "2.2.4";
-  format = "setuptools";
+  version = "3.0.1";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.11";
 
   src = fetchPypi {
     pname = "intensity_normalization";
     inherit version;
-    hash = "sha256-s/trDIRoqLFj3NO+iv3E+AEB4grBAHDlEL6+TCdsgmg=";
+    hash = "sha256-d5f+Ug/ta9RQjk3JwHmVJQr8g93glzf7IcmLxLeA1tQ=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.cfg --replace "!=3.10.*," "" --replace "!=3.11.*" ""
-    substituteInPlace setup.cfg --replace "pytest-runner" ""
-  '';
+  build-system = [ hatchling ];
 
-  pythonRelaxDeps = [ "nibabel" ];
-
-  propagatedBuildInputs = [
-    matplotlib
+  dependencies = [
     nibabel
     numpy
-    pydicom
-    pymedio
     scikit-fuzzy
-    scikit-image
-    scikit-learn
     scipy
-    simpleitk
-    statsmodels
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
   enabledTestPaths = [ "tests" ];
 
   pythonImportsCheck = [
     "intensity_normalization"
-    "intensity_normalization.normalize"
-    "intensity_normalization.plot"
-    "intensity_normalization.util"
+    "intensity_normalization.adapters"
+    "intensity_normalization.domain"
+    "intensity_normalization.normalizers"
+    "intensity_normalization.services"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/jcreinhold/intensity-normalization";
     description = "MRI intensity normalization tools";
-    maintainers = with maintainers; [ bcdarwin ];
-    license = licenses.asl20;
+    changelog = "https://github.com/jcreinhold/intensity-normalization/releases/tag/${version}";
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    license = lib.licenses.asl20;
+    mainProgram = "intensity-normalize";
   };
 }
