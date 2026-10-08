From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] platformio-core: use python3Packages.marshmallow_3
Date: Thu, 08 Oct 2026 13:02:05 +0000
Message-ID: <571719.patch.529fa6342e8f@nixpkgs.nixlore.dev>
In-Reply-To: <571719@nixpkgs.nixlore.dev>
References: <571719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571719/commits/529fa6342e8f270231b13439ee6438eae8471007
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the private python package set that pinned marshmallow 3.26.1
with the shared marshmallow_3 attribute (3.26.2). Nothing else in
platformio's closure depends on marshmallow, so no package set override
is needed anymore.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pl/platformio-core/package.nix | 32 +++------------------
 1 file changed, 4 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/pl/platformio-core/package.nix b/pkgs/by-name/pl/platformio-core/package.nix
index 13412ef77db5..dd2c354be6b2 100644
--- a/pkgs/by-name/pl/platformio-core/package.nix
+++ b/pkgs/by-name/pl/platformio-core/package.nix
@@ -11,31 +11,7 @@
   udevCheckHook,
 }:
 
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      marshmallow = super.marshmallow.overridePythonAttrs (oldAttrs: rec {
-        version = "3.26.1";
-        src = fetchFromGitHub {
-          owner = "marshmallow-code";
-          repo = "marshmallow";
-          tag = version;
-          hash = "sha256-l5pEhv8D6jRlU24SlsGQEkXda/b7KUdP9mAqrZCbl38=";
-        };
-
-        dependencies = with python3.pkgs; [ packaging ];
-
-        disabledTests = [
-          # 'year must be in 1..9999, not 292278994' instead of 'out of range'
-          "test_from_timestamp_with_overflow_value"
-        ];
-      });
-    };
-  };
-  python3Packages = python.pkgs;
-in
-with python3Packages;
+with python3.pkgs;
 buildPythonApplication rec {
   pname = "platformio";
   version = "6.1.19";
@@ -56,7 +32,7 @@ buildPythonApplication rec {
 
   patches = [
     (replaceVars ./interpreter.patch {
-      interpreter = (python3Packages.python.withPackages (_: dependencies)).interpreter;
+      interpreter = (python3.withPackages (_: dependencies)).interpreter;
     })
     (replaceVars ./use-local-spdx-license-list.patch {
       spdx_license_list_data = spdx-license-list-data.json;
@@ -100,7 +76,7 @@ buildPythonApplication rec {
     git
     intelhex
     lockfile
-    marshmallow
+    marshmallow_3
     packaging
     pip
     pyelftools
@@ -243,7 +219,7 @@ buildPythonApplication rec {
   ];
 
   passthru = {
-    python = python3Packages.python;
+    python = python3;
   };
 
   meta = {
