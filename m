From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.openapi-pydantic: 0.5.1 -> 0.6.0
Date: Tue, 15 Sep 2026 07:14:57 +0000
Message-ID: <563493.patch.cfb961e139cf@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/cfb961e139cf54b5edc57228b6c80bd2338674bc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mike-oakley/openapi-pydantic/compare/v0.5.1...v0.6.0

Changelog: https://github.com/mike-oakley/openapi-pydantic/releases/tag/v0.6.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../openapi-pydantic/default.nix              | 29 ++++++++++++++-----
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/openapi-pydantic/default.nix b/pkgs/development/python-modules/openapi-pydantic/default.nix
index da4053638982..904981174eff 100644
--- a/pkgs/development/python-modules/openapi-pydantic/default.nix
+++ b/pkgs/development/python-modules/openapi-pydantic/default.nix
@@ -2,24 +2,33 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+
+  # build-system
+  hatchling,
+
+  # dependencies
   pydantic,
+
+  # tests
+  openapi-spec-validator,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "openapi-pydantic";
-  version = "0.5.1";
+  version = "0.6.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mike-oakley";
     repo = "openapi-pydantic";
-    rev = "v${version}";
-    hash = "sha256-SMAjzHGuu+QVWe/y8jQ4UWJI9f+pLR2BxgjvE6vOT0Q=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8vjZ2Sy5LY3h5PacLyUIga/xorGM27WmWxAHI6i7wUs=";
   };
 
   build-system = [
-    poetry-core
+    hatchling
   ];
 
   dependencies = [
@@ -30,10 +39,16 @@ buildPythonPackage rec {
     "openapi_pydantic"
   ];
 
+  nativeCheckInputs = [
+    openapi-spec-validator
+    pytestCheckHook
+  ];
+
   meta = {
     description = "Pydantic OpenAPI schema implementation";
     homepage = "https://github.com/mike-oakley/openapi-pydantic";
+    changelog = "https://github.com/mike-oakley/openapi-pydantic/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ taha-yassine ];
   };
-}
+})
