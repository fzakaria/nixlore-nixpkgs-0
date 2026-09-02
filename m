From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apm-cli: 0.21.0 -> 0.29.0
Date: Wed, 02 Sep 2026 23:36:24 +0000
Message-ID: <559322.patch.bfb94bc0255d@nixpkgs.nixlore.dev>
In-Reply-To: <559322@nixpkgs.nixlore.dev>
References: <559322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559322/commits/bfb94bc0255d2997ad7bcdaf431cc7d7c673f080
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/microsoft/apm/blob/refs/tags/v0.29.0/CHANGELOG.md
---
 pkgs/by-name/ap/apm-cli/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ap/apm-cli/package.nix b/pkgs/by-name/ap/apm-cli/package.nix
index 4730ddb4720a..9c973b4f1349 100644
--- a/pkgs/by-name/ap/apm-cli/package.nix
+++ b/pkgs/by-name/ap/apm-cli/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "apm-cli";
-  version = "0.21.0";
+  version = "0.29.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -15,13 +15,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "microsoft";
     repo = "apm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wotyqsg/1nbjttMk+4wpGK76+kaL7j6oMH61NwsTuNc=";
+    hash = "sha256-0aVqPRRaVjV3qoE+Fh3L98HUmBlAtu3pMiTSxVDj4Ak=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"llm-github-models>=0.1.0",' ""
-  '';
+  pythonRemoveDeps = [
+    # Not in nixpkgs and the game is not worth the candle for this package.
+    "llm-github-models"
+  ];
 
   build-system = with python3Packages; [
     setuptools
@@ -33,8 +33,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     filelock
     gitpython
     llm
-    # Not in nixpkgs and the game is not worth the candle for this package.
-    # llm-github-models
     python-frontmatter
     pyyaml
     requests
@@ -42,8 +40,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     rich-click
     ruamel-yaml
     toml
-    tomli
+    tomlkit
+    truststore
     watchdog
+    websockets
   ];
 
   optional-dependencies = with python3Packages; {
