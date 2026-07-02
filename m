From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/39] python3Packages.google-cloud-logging: 3.13.0 -> 3.16.0
Date: Thu, 02 Jul 2026 11:06:40 +0000
Message-ID: <537770.patch.2edaccc3905e@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/2edaccc3905ea7c0cf53ba3e2d4883ab8922e3cb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/googleapis/google-cloud-python/blob/3.16.0/packages/google-cloud-logging/CHANGELOG.md
---
 .../python-modules/google-cloud-logging/default.nix    | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-logging/default.nix b/pkgs/development/python-modules/google-cloud-logging/default.nix
index b422a3dceab8..f4de6a36e21a 100644
--- a/pkgs/development/python-modules/google-cloud-logging/default.nix
+++ b/pkgs/development/python-modules/google-cloud-logging/default.nix
@@ -23,13 +23,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-logging";
-  version = "3.13.0";
+  version = "3.16.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_logging";
     inherit version;
-    hash = "sha256-Oq4Fc7GhpPWezfRXH054gbWCO9Ep/kaVYcHEmn+opME=";
+    hash = "sha256-CKMHa48PckIZ1vc7KiQu9p1R6LziJhM66+QaJfI/VAA=";
   };
 
   build-system = [ setuptools ];
@@ -77,8 +77,6 @@ buildPythonPackage rec {
     # Tests require credentials
     "tests/system/test_system.py"
     "tests/unit/test__gapic.py"
-    # Exclude performance tests
-    "tests/performance/test_performance.py"
   ];
 
   pythonImportsCheck = [
@@ -88,8 +86,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Stackdriver Logging API client library";
-    homepage = "https://github.com/googleapis/python-logging";
-    changelog = "https://github.com/googleapis/python-logging/blob/v${version}/CHANGELOG.md";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-logging";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/${version}/packages/google-cloud-logging/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
