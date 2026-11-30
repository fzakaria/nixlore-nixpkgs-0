From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.snowflake-core: add missing dependencies
Date: Mon, 30 Nov 2026 23:09:17 +0000
Message-ID: <595841.patch.3fe008a30c5f@nixpkgs.nixlore.dev>
In-Reply-To: <595841@nixpkgs.nixlore.dev>
References: <595841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595841/commits/3fe008a30c5f816adf253d9da4976461de3036e1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snowflake-core/default.nix      | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snowflake-core/default.nix b/pkgs/development/python-modules/snowflake-core/default.nix
index 25883b337e01..4f177bb06eb7 100644
--- a/pkgs/development/python-modules/snowflake-core/default.nix
+++ b/pkgs/development/python-modules/snowflake-core/default.nix
@@ -1,14 +1,21 @@
 {
   lib,
   buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  certifi,
+  packaging,
   pydantic,
   python-dateutil,
   requests,
   snowflake-connector-python,
   pyyaml,
+  typing-extensions,
   urllib3,
-  fetchPypi,
-  hatchling,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -26,11 +33,14 @@ buildPythonPackage (finalAttrs: {
   build-system = [ hatchling ];
 
   dependencies = [
+    certifi
+    packaging
     pydantic
     python-dateutil
     pyyaml
     requests
     snowflake-connector-python
+    typing-extensions
     urllib3
   ];
 
