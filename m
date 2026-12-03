From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python3Packages.python-qube-heatpump: 1.17.0 -> 1.19.0
Date: Thu, 03 Dec 2026 01:25:48 +0000
Message-ID: <596878.patch.90609271b1cc@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/90609271b1cc52c83c86c75fb22321f4c9c287f5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MattieGit/python-qube-heatpump/compare/v1.17.0...v1.19.0

Changelog: https://github.com/MattieGit/python-qube-heatpump/releases/tag/v1.19.0
---
 .../python-modules/python-qube-heatpump/default.nix   | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-qube-heatpump/default.nix b/pkgs/development/python-modules/python-qube-heatpump/default.nix
index 25b719a809ef..0439ac9402ff 100644
--- a/pkgs/development/python-modules/python-qube-heatpump/default.nix
+++ b/pkgs/development/python-modules/python-qube-heatpump/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  pymodbus,
+  modbus-connection,
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
@@ -12,22 +12,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-qube-heatpump";
-  version = "1.17.0";
+  version = "1.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MattieGit";
     repo = "python-qube-heatpump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-83eYbL2mS+821f9hDQe/ladPK+ThFawp+Ij7eI8mtng=";
+    hash = "sha256-tIh7h/B28b0m6NmfyUM4iHnzJ6HfUMDGIlekY9wwZ0o=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
-    pymodbus
+    modbus-connection
     zeroconf
-  ];
+  ]
+  ++ modbus-connection.optional-dependencies.tmodbus;
 
   nativeCheckInputs = [
     pytest-asyncio
