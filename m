From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.highdicom: 0.25.1 -> 0.26.1
Date: Sat, 16 Aug 2025 14:25:07 +0000
Message-ID: <434242.patch.0272b5951c9c@nixpkgs.nixlore.dev>
In-Reply-To: <434242@nixpkgs.nixlore.dev>
References: <434242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434242/commits/0272b5951c9ca359e869710dc5e1386e3f1fd5b5
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/highdicom/default.nix            | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/highdicom/default.nix b/pkgs/development/python-modules/highdicom/default.nix
index 68eb98368a77..abfb7f2badd5 100644
--- a/pkgs/development/python-modules/highdicom/default.nix
+++ b/pkgs/development/python-modules/highdicom/default.nix
@@ -6,7 +6,6 @@
   pytestCheckHook,
   numpy,
   pillow,
-  pillow-jpls,
   pydicom,
   pylibjpeg,
   pylibjpeg-libjpeg,
@@ -25,7 +24,7 @@ let
 in
 buildPythonPackage rec {
   pname = "highdicom";
-  version = "0.25.1";
+  version = "0.26.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -34,7 +33,7 @@ buildPythonPackage rec {
     owner = "MGHComputationalPathology";
     repo = "highdicom";
     tag = "v${version}";
-    hash = "sha256-AwKaqCqPjLyNwXomV/pxijpsTQajekBO/rgLQJpuYww=";
+    hash = "sha256-zaa0daGMQHktYkG56JA2a7s5UZSv8AbinO5roe9rWQc=";
   };
 
   build-system = [
@@ -44,7 +43,6 @@ buildPythonPackage rec {
   dependencies = [
     numpy
     pillow
-    pillow-jpls
     pydicom
     typing-extensions
   ];
@@ -70,6 +68,7 @@ buildPythonPackage rec {
 
   disabledTests = [
     # require pyjpegls
+    "test_construction_10"
     "test_jpegls_monochrome"
     "test_jpegls_rgb"
     "test_jpeglsnearlossless_monochrome"
@@ -98,11 +97,11 @@ buildPythonPackage rec {
   # updates the wrong fetcher
   passthru.skipBulkUpdate = true;
 
-  meta = with lib; {
+  meta = {
     description = "High-level DICOM abstractions for Python";
     homepage = "https://highdicom.readthedocs.io";
     changelog = "https://github.com/ImagingDataCommons/highdicom/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bcdarwin ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
   };
 }
