From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ida-hcli: 0.28.0 -> 0.29.0
Date: Wed, 02 Dec 2026 08:34:46 +0000
Message-ID: <596483.patch.43c75451ea28@nixpkgs.nixlore.dev>
In-Reply-To: <596483@nixpkgs.nixlore.dev>
References: <596483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596483/commits/43c75451ea280c9aa70f32581fff6c1f549b33c4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/HexRaysSA/ida-hcli/blob/refs/tags/v0.29.0/CHANGELOG.md
---
 pkgs/development/python-modules/ida-hcli/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ida-hcli/default.nix b/pkgs/development/python-modules/ida-hcli/default.nix
index 82aaf43da015..a1c8f22de9c3 100644
--- a/pkgs/development/python-modules/ida-hcli/default.nix
+++ b/pkgs/development/python-modules/ida-hcli/default.nix
@@ -10,6 +10,7 @@
   pexpect,
   pip,
   platformdirs,
+  pyarrow,
   pydantic,
   pytest-asyncio,
   pytest-httpx,
@@ -24,18 +25,19 @@
   tomli,
   truststore,
   writableTmpDirAsHomeHook,
+  zstandard,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ida-hcli";
-  version = "0.28.0";
+  version = "0.29.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "HexRaysSA";
     repo = "ida-hcli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k8leKdGUXXCqcp7NrzYTgy3Gzh4uAkFyP6KD+bEWiIM=";
+    hash = "sha256-u4AG1yA9Xc7VP7t0ye1zugQ13NYovVaoAjuQyoQxNvk=";
   };
 
   postPatch = ''
@@ -60,9 +62,11 @@ buildPythonPackage (finalAttrs: {
     tenacity
     tomli
     truststore
+    zstandard
   ];
 
   nativeCheckInputs = [
+    pyarrow
     pexpect
     pytest-asyncio
     pytest-httpx
@@ -97,6 +101,8 @@ buildPythonPackage (finalAttrs: {
     "test_download_cell_wheelhouse_skips_optional_dependency_without_wheels"
     "test_download_cell_wheelhouse_fails_for_required_python_dependency_without_wheels"
     "test_bundle_create_downloads_wheels_without_ida"
+    # Unknown format
+    "test_format_option_is_gone"
   ];
 
   passthru.updateScript = nix-update-script { };
