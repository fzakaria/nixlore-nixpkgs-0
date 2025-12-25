From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.medvol: modernize
Date: Thu, 25 Dec 2025 03:07:21 +0000
Message-ID: <473992.patch.bf7801183bde@nixpkgs.nixlore.dev>
In-Reply-To: <473992@nixpkgs.nixlore.dev>
References: <473992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473992/commits/bf7801183bde96070894e3908749d7385edbfe7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/medvol/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/medvol/default.nix b/pkgs/development/python-modules/medvol/default.nix
index 30498103870b..254db56a7fa2 100644
--- a/pkgs/development/python-modules/medvol/default.nix
+++ b/pkgs/development/python-modules/medvol/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   setuptools,
   numpy,
@@ -13,12 +12,10 @@ buildPythonPackage rec {
   version = "0.0.18";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "MIC-DKFZ";
     repo = "medvol";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-PUZZRF5KzfvwI335H1tnUtGa2+zdnL6J5NArqQWL7tM=";
   };
 
@@ -36,7 +33,7 @@ buildPythonPackage rec {
   meta = {
     description = "Wrapper for loading medical 3D image volumes such as NIFTI or NRRD images";
     homepage = "https://github.com/MIC-DKFZ/medvol";
-    changelog = "https://github.com/MIC-DKFZ/MedVol/releases/tag/v${version}";
+    changelog = "https://github.com/MIC-DKFZ/MedVol/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
