From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cloudevents: 1.10.1 -> 1.12.0
Date: Sun, 31 Aug 2025 15:07:12 +0000
Message-ID: <438940.patch.bca7b4866ad4@nixpkgs.nixlore.dev>
In-Reply-To: <438940@nixpkgs.nixlore.dev>
References: <438940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438940/commits/bca7b4866ad4dc5bc5c5e9501ba64e0cca81dba9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cloudevents/default.nix         | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cloudevents/default.nix b/pkgs/development/python-modules/cloudevents/default.nix
index 24b0d9477d61..5324f3ab5ee6 100644
--- a/pkgs/development/python-modules/cloudevents/default.nix
+++ b/pkgs/development/python-modules/cloudevents/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  wheel,
   deprecation,
   flask,
   pydantic,
@@ -15,19 +14,18 @@
 
 buildPythonPackage rec {
   pname = "cloudevents";
-  version = "1.10.1";
+  version = "1.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloudevents";
     repo = "sdk-python";
     tag = version;
-    hash = "sha256-YIvEAofWmnUblRd4jV3Zi3VdfocOnD05CMVm/abngyg=";
+    hash = "sha256-0WdCBwYz3XJWjUP0gf+IWdF4ZgPHFvUZFoQp9taqNz8=";
   };
 
   build-system = [
     setuptools
-    wheel
   ];
 
   pythonImportsCheck = [ "cloudevents" ];
@@ -44,11 +42,13 @@ buildPythonPackage rec {
 
   disabledTestPaths = [ "samples/http-image-cloudevents/image_sample_test.py" ];
 
-  meta = with lib; {
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
     description = "Python SDK for CloudEvents";
     homepage = "https://github.com/cloudevents/sdk-python";
     changelog = "https://github.com/cloudevents/sdk-python/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ GaetanLepage ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }
