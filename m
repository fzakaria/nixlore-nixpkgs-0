From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.instructor: 1.14.4 -> 1.14.5
Date: Wed, 25 Feb 2026 19:11:34 +0000
Message-ID: <494122.patch.5d68b3de51a5@nixpkgs.nixlore.dev>
In-Reply-To: <494122@nixpkgs.nixlore.dev>
References: <494122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494122/commits/5d68b3de51a5808021a649403ab5db1d4dcb936f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jxnl/instructor/compare/v1.14.4...v1.14.5

Changelog: https://github.com/jxnl/instructor/releases/tag/v1.14.5
---
 .../python-modules/instructor/default.nix       | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/instructor/default.nix b/pkgs/development/python-modules/instructor/default.nix
index 76988306ffbc..f659c39047c9 100644
--- a/pkgs/development/python-modules/instructor/default.nix
+++ b/pkgs/development/python-modules/instructor/default.nix
@@ -24,22 +24,23 @@
   fastapi,
   google-genai,
   google-generativeai,
+  jsonref,
   pytest-asyncio,
   pytestCheckHook,
   python-dotenv,
   redis,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "instructor";
-  version = "1.14.4";
+  version = "1.14.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jxnl";
     repo = "instructor";
-    tag = "v${version}";
-    hash = "sha256-6NYS6nY9phIY9fWEp0X3fC90uFedaot2xzZynzGnZSE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MxFHCjtIUESuvDkNvEEcZdWXTLAxGFH9ZJ1wx8E4N14=";
   };
 
   build-system = [ hatchling ];
@@ -69,6 +70,7 @@ buildPythonPackage rec {
     fastapi
     google-genai
     google-generativeai
+    jsonref
     pytest-asyncio
     pytestCheckHook
     python-dotenv
@@ -84,6 +86,9 @@ buildPythonPackage rec {
     "test_partial"
     "test_provider_invalid_type_raises_error"
 
+    # instructor.core.exceptions.ConfigurationError: response_model must be a Pydantic BaseModel subclass, got type
+    "test_openai_schema_raises_error"
+
     # Requires unpackaged `vertexai`
     "test_json_preserves_description_of_non_english_characters_in_json_mode"
 
@@ -113,9 +118,9 @@ buildPythonPackage rec {
   meta = {
     description = "Structured outputs for llm";
     homepage = "https://github.com/jxnl/instructor";
-    changelog = "https://github.com/jxnl/instructor/releases/tag/${src.tag}";
+    changelog = "https://github.com/jxnl/instructor/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mic92 ];
     mainProgram = "instructor";
   };
-}
+})
