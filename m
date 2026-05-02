From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchtastic: 0.10.2 -> 0.10.9
Date: Sat, 02 May 2026 19:46:03 +0000
Message-ID: <515948.patch.28357d43240a@nixpkgs.nixlore.dev>
In-Reply-To: <515948@nixpkgs.nixlore.dev>
References: <515948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515948/commits/28357d43240a3c8b10f7af80703ef995d61f5305
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jeremiah-k/fetchtastic/releases/tag/0.10.9
---
 pkgs/by-name/fe/fetchtastic/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fetchtastic/package.nix b/pkgs/by-name/fe/fetchtastic/package.nix
index 6b0c3f44be70..fc7e867ec9c8 100644
--- a/pkgs/by-name/fe/fetchtastic/package.nix
+++ b/pkgs/by-name/fe/fetchtastic/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "fetchtastic";
-  version = "0.10.2";
+  version = "0.10.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeremiah-k";
     repo = "fetchtastic";
     tag = finalAttrs.version;
-    hash = "sha256-E8f0je4w4sTmf/EX9I8dZ4Ge4bsEvr8E6S5i02n5k+E=";
+    hash = "sha256-eFDj3qv3cYt/7tf+v93QwqoVLEEfpt21g4l0MrLTaLc=";
   };
 
   pythonRelaxDeps = [ "platformdirs" ];
@@ -22,6 +22,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
+    aiofiles
+    aiohttp
     packaging
     pick
     platformdirs
@@ -32,6 +34,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   nativeCheckInputs = with python3.pkgs; [
+    pytest-asyncio
     pytest-cov-stub
     pytest-mock
     pytestCheckHook
