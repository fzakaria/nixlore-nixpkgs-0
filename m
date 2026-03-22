From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.weasel: 0.4.3 -> 1.0.0
Date: Sun, 22 Mar 2026 16:28:13 +0000
Message-ID: <502242.patch.1b50444fcd74@nixpkgs.nixlore.dev>
In-Reply-To: <502242@nixpkgs.nixlore.dev>
References: <502242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502242/commits/1b50444fcd74bf5c8b97ddc835ad00892d341d1a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/explosion/weasel/releases/tag/release-v1.0.0
---
 .../python-modules/weasel/default.nix         | 35 +++++++++++--------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/weasel/default.nix b/pkgs/development/python-modules/weasel/default.nix
index fb4b108a66bf..08ec267adb12 100644
--- a/pkgs/development/python-modules/weasel/default.nix
+++ b/pkgs/development/python-modules/weasel/default.nix
@@ -9,9 +9,8 @@
   # dependencies
   cloudpathlib,
   confection,
-  packaging,
+  httpx,
   pydantic,
-  requests,
   smart-open,
   srsly,
   typer,
@@ -19,33 +18,30 @@
 
   # tests
   pytestCheckHook,
+
+  # passthru
+  nix-update-script,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "weasel";
-  version = "0.4.3";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "weasel";
-    tag = "release-v${version}";
-    hash = "sha256-Xd7cJlUi/a8gwtnuO9wqZiHT1xVMbp6V6Ha+Kyr4tFE=";
+    tag = "release-v${finalAttrs.version}";
+    hash = "sha256-yiLoLdnDfKby1Ez1hKGL9DxazQto57Zn0DlRmGLurOs=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace-fail "typer-slim" "typer"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
     cloudpathlib
     confection
-    packaging
+    httpx
     pydantic
-    requests
     smart-open
     srsly
     typer
@@ -65,12 +61,21 @@ buildPythonPackage rec {
     "test_project_git_file_asset"
   ];
 
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "release-v(.*)"
+      ];
+    };
+  };
+
   meta = {
     description = "Small and easy workflow system";
     homepage = "https://github.com/explosion/weasel/";
-    changelog = "https://github.com/explosion/weasel/releases/tag/${src.tag}";
+    changelog = "https://github.com/explosion/weasel/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "weasel";
   };
-}
+})
