From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/30] treewide: disable python bulk updater for monorepo pydantic/pydantic
Date: Fri, 18 Sep 2026 19:12:10 +0000
Message-ID: <564691.patch.b7595714668b@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/b7595714668be31e1ab5d4dca1e41af5268a6586
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-core/default.nix | 6 +++++-
 pkgs/development/python-modules/pydantic/1.nix            | 5 +++++
 pkgs/development/python-modules/pydantic/default.nix      | 5 +++++
 3 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
index 6f580895976f..fdb5c4e29970 100644
--- a/pkgs/development/python-modules/pydantic-core/default.nix
+++ b/pkgs/development/python-modules/pydantic-core/default.nix
@@ -52,7 +52,11 @@ let
 
     # escape infinite recursion with pydantic via inline-snapshot
     doCheck = false;
-    passthru.tests.pytest = pydantic-core.overridePythonAttrs { doCheck = true; };
+    passthru = {
+      # bulk updater uses wrong tag
+      skipBulkUpdate = true;
+      tests.pytest = pydantic-core.overridePythonAttrs { doCheck = true; };
+    };
 
     nativeCheckInputs = [
       pytestCheckHook
diff --git a/pkgs/development/python-modules/pydantic/1.nix b/pkgs/development/python-modules/pydantic/1.nix
index a5753f5ff525..bc7c62c5a148 100644
--- a/pkgs/development/python-modules/pydantic/1.nix
+++ b/pkgs/development/python-modules/pydantic/1.nix
@@ -61,6 +61,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pydantic" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     description = "Data validation and settings management using Python type hinting";
     homepage = "https://github.com/pydantic/pydantic";
diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index e513ceaa3218..46432aeeba1d 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -91,6 +91,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pydantic" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     description = "Data validation and settings management using Python type hinting";
     homepage = "https://github.com/pydantic/pydantic";
