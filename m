From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.python-google-drive-api: 0.1.0 -> 0.2.0
Date: Wed, 07 Oct 2026 16:29:54 +0000
Message-ID: <571402.patch.740f2e3d169d@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/740f2e3d169d7ca27e991822c62931d1474c2cfd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-google-drive-api/default.nix    | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-google-drive-api/default.nix b/pkgs/development/python-modules/python-google-drive-api/default.nix
index 2bc002671006..7bdf8fc3b193 100644
--- a/pkgs/development/python-modules/python-google-drive-api/default.nix
+++ b/pkgs/development/python-modules/python-google-drive-api/default.nix
@@ -4,20 +4,22 @@
   fetchFromGitHub,
   lib,
   mashumaro,
+  pytest-aiohttp,
+  pytest-cov-stub,
   pytestCheckHook,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "python-google-drive-api";
-  version = "0.1.0";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "python-google-drive-api";
     tag = "v${version}";
-    hash = "sha256-3es2rmndahH+DMEEwjBxyZKd27qDZIocPbzScF7B5fA=";
+    hash = "sha256-EodSAk8p0j9YjfTLiMwbhlHRk9VL7ec5zlYMXHIkPVg=";
   };
 
   build-system = [ setuptools ];
@@ -30,6 +32,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "google_drive_api" ];
 
   nativeCheckInputs = [
+    pytest-aiohttp
+    pytest-cov-stub
     pytestCheckHook
   ];
 
