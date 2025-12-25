From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.cloudsplaining: 0.8.1 -> 0.8.2
Date: Thu, 25 Dec 2025 11:33:53 +0000
Message-ID: <474078.patch.17615f54fbb5@nixpkgs.nixlore.dev>
In-Reply-To: <474078@nixpkgs.nixlore.dev>
References: <474078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474078/commits/17615f54fbb541caa0dad5d02099cf36d0f3e16e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/salesforce/cloudsplaining/releases/tag/0.8.2
---
 .../python-modules/cloudsplaining/default.nix            | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cloudsplaining/default.nix b/pkgs/development/python-modules/cloudsplaining/default.nix
index 0d0bfb7802c5..ca89646dfa00 100644
--- a/pkgs/development/python-modules/cloudsplaining/default.nix
+++ b/pkgs/development/python-modules/cloudsplaining/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "cloudsplaining";
-  version = "0.8.1";
+  version = "0.8.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -28,13 +28,10 @@ buildPythonPackage rec {
     owner = "salesforce";
     repo = "cloudsplaining";
     tag = version;
-    hash = "sha256-Ix4SlkGMtserksazXCk0XcDhmxNcfV/QCVsDJjWbu2k=";
+    hash = "sha256-Abp/uvH1IYO/rb2o+7uI0Ef6q7K6T0kN1mo+Qit438E=";
   };
 
-  postPatch = ''
-    # Ignore pinned versions
-    sed -i "s/'\(.*\)\(==\|>=\).*'/'\1'/g" requirements.txt
-  '';
+  pythonRelaxDeps = true;
 
   build-system = [ setuptools ];
 
