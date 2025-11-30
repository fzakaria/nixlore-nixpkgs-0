From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pylast: 6.0.0 -> 7.0.0
Date: Sun, 30 Nov 2025 11:18:29 +0000
Message-ID: <466545.patch.f19d467c70d5@nixpkgs.nixlore.dev>
In-Reply-To: <466545@nixpkgs.nixlore.dev>
References: <466545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466545/commits/f19d467c70d525cc91dc87401c9dcac362c2a260
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pylast/pylast/releases/tag/7.0.0
---
 pkgs/development/python-modules/pylast/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylast/default.nix b/pkgs/development/python-modules/pylast/default.nix
index 3a010b5fe456..239a20e05a88 100644
--- a/pkgs/development/python-modules/pylast/default.nix
+++ b/pkgs/development/python-modules/pylast/default.nix
@@ -7,19 +7,20 @@
   hatchling,
   httpx,
   pytest-random-order,
+  pytest-recording,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pylast";
-  version = "6.0.0";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pylast";
     repo = "pylast";
     tag = version;
-    hash = "sha256-mwPiHTLFvaCFPZGqi0+T223Ickbm5JP2MJj4gqaj/qo=";
+    hash = "sha256-u+wQxw0F/1oB8Kr4terSPo/8/RyPhiKxU0GruZo73H0=";
   };
 
   build-system = [
@@ -30,9 +31,10 @@ buildPythonPackage rec {
   dependencies = [ httpx ];
 
   nativeCheckInputs = [
+    flaky
     pytest-random-order
+    pytest-recording
     pytestCheckHook
-    flaky
   ];
 
   pythonImportsCheck = [ "pylast" ];
