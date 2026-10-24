From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.blastdns: 1.9.1-unstable-2026-04-15 -> 2.0.2-unstable-2026-10-21
Date: Sat, 24 Oct 2026 22:50:27 +0000
Message-ID: <578555.patch.1925ac5fb8cc@nixpkgs.nixlore.dev>
In-Reply-To: <578555@nixpkgs.nixlore.dev>
References: <578555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578555/commits/1925ac5fb8cc8653c46666eb3fdc27c96ce11965
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blastdns/default.nix        | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/blastdns/default.nix b/pkgs/development/python-modules/blastdns/default.nix
index 77c7ea11b3ac..efb67d211eb6 100644
--- a/pkgs/development/python-modules/blastdns/default.nix
+++ b/pkgs/development/python-modules/blastdns/default.nix
@@ -14,23 +14,22 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "blastdns";
-  version = "1.9.1-unstable-2026-04-15";
+  version = "2.0.2-unstable-2026-10-21";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "blacklanternsecurity";
     repo = "blastdns";
-    rev = "a35704b0ec2f6d800da8f85505bfff1893172869";
-    hash = "sha256-N0IbnKz/JdZogJhRHMNaZhhMt2LM9Vhs1ETLqeksE2k=";
+    # https://github.com/blacklanternsecurity/blastdns/issues/142
+    rev = "e5a9ab0c9dcbc82ccede5dc6eaf3d2db5b11d61a";
+    hash = "sha256-lfEAnTR4SrVHY/XGW1MLkaMUT4aXd2kt0iOkwbAyYLQ=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-wBC/T/XUSfxurujQy/B8zXxZthpUWczKT9qdnG4BK7w=";
+    hash = "sha256-QGp4EqOEXSMSeE0ZT85SzpIGrhva//MXKEjZEd7oYgY=";
   };
 
   build-system = [
@@ -63,12 +62,13 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
-    # Tests requires host system DNS config files that are absent in sandboxed builds.
-    "test_get_system_resolvers"
+    # Tests requires host system DNS config files that are absent in sandboxed builds
     "test_client_resolve"
+    "test_get_system_resolvers"
     "test_mock_matches_real_client"
-    "test_zone_transfer_success"
+    "test_stats_account_for_every_query"
     "test_zone_transfer_nonexistent_zone"
+    "test_zone_transfer_success"
   ];
 
   pythonImportsCheck = [ "blastdns" ];
