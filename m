From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.reolink: refactor
Date: Fri, 22 Aug 2025 10:37:44 +0000
Message-ID: <435849.patch.757ff4df878d@nixpkgs.nixlore.dev>
In-Reply-To: <435849@nixpkgs.nixlore.dev>
References: <435849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435849/commits/757ff4df878de8113ddb95b8365b2afdb1ada596
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/reolink/default.nix           | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/reolink/default.nix b/pkgs/development/python-modules/reolink/default.nix
index 9658b0890cc9..89d4837c6421 100644
--- a/pkgs/development/python-modules/reolink/default.nix
+++ b/pkgs/development/python-modules/reolink/default.nix
@@ -6,16 +6,14 @@
   fetchFromGitHub,
   ffmpeg-python,
   pytestCheckHook,
-  pythonOlder,
   requests,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "reolink";
   version = "0.64";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.8";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fwestenberg";
@@ -24,7 +22,9 @@ buildPythonPackage rec {
     hash = "sha256-3r5BwVlNolji2HIGjqv8gkizx4wWxrKYkiNmSJedKmI=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     ffmpeg-python
     requests
@@ -57,11 +57,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "reolink" ];
 
+  passthru.skipBulkUpdate = true;
+
   meta = with lib; {
     description = "Module to interact with the Reolink IP camera API";
     homepage = "https://github.com/fwestenberg/reolink";
-    changelog = "https://github.com/fwestenberg/reolink/releases/tag/v${version}";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/fwestenberg/reolink/releases/tag/${src.tag}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
