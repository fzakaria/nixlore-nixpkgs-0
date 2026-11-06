From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.python-qube-heatpump: 1.15.0 -> 1.17.0
Date: Fri, 06 Nov 2026 01:24:12 +0000
Message-ID: <583840.patch.df637d92efe3@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/df637d92efe34313f5bd32fa77fcc683840d2b5f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MattieGit/python-qube-heatpump/compare/v1.15.0...v1.17.0

Changelog: https://github.com/MattieGit/python-qube-heatpump/releases/tag/v1.17.0
---
 .../python-modules/python-qube-heatpump/default.nix    | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-qube-heatpump/default.nix b/pkgs/development/python-modules/python-qube-heatpump/default.nix
index 59adfbccd7bd..25b719a809ef 100644
--- a/pkgs/development/python-modules/python-qube-heatpump/default.nix
+++ b/pkgs/development/python-modules/python-qube-heatpump/default.nix
@@ -7,23 +7,27 @@
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
+  zeroconf,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-qube-heatpump";
-  version = "1.15.0";
+  version = "1.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MattieGit";
     repo = "python-qube-heatpump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CKILZdoFMIEkRT7KIa8AQaBJXzis/h8Yaf78OF4zjgc=";
+    hash = "sha256-83eYbL2mS+821f9hDQe/ladPK+ThFawp+Ij7eI8mtng=";
   };
 
   build-system = [ hatchling ];
 
-  dependencies = [ pymodbus ];
+  dependencies = [
+    pymodbus
+    zeroconf
+  ];
 
   nativeCheckInputs = [
     pytest-asyncio
