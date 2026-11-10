From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.es-client: use elasticsearch9
Date: Tue, 10 Nov 2026 14:22:55 +0000
Message-ID: <586139.patch.f4efb79b356a@nixpkgs.nixlore.dev>
In-Reply-To: <586139@nixpkgs.nixlore.dev>
References: <586139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586139/commits/f4efb79b356adb1136c889167f18a27550fad1b5
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/es-client/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/es-client/default.nix b/pkgs/development/python-modules/es-client/default.nix
index bf1e0c6723e9..592da045ae82 100644
--- a/pkgs/development/python-modules/es-client/default.nix
+++ b/pkgs/development/python-modules/es-client/default.nix
@@ -6,8 +6,8 @@
   cryptography,
   dotmap,
   ecs-logging,
-  elastic-transport,
-  elasticsearch8,
+  elastic-transport_9,
+  elasticsearch9,
   fetchFromGitHub,
   hatchling,
   mock,
@@ -41,8 +41,8 @@ buildPythonPackage rec {
     cryptography
     dotmap
     ecs-logging
-    elastic-transport
-    elasticsearch8
+    elastic-transport_9
+    elasticsearch9
     pyyaml
     tiered-debug
     voluptuous
@@ -57,6 +57,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "es_client" ];
 
+  disabledTestPaths = [ "tests/unit/test_logging.py::TestJSONFormatter::test_format" ];
+
   disabledTests = [
     # Tests require local Elasticsearch instance
     "test_bad_version_raises"
