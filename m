From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/57] python3Packages.heatmiserv3: 2.0.3 -> 2.0.6
Date: Wed, 07 Jan 2026 18:10:11 +0000
Message-ID: <477824.patch.130fe9babca5@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/130fe9babca5092ed6328534434c0741eec273dc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/andylockran/heatmiserV3/compare/2.0.3...2.0.6
---
 .../python-modules/heatmiserv3/default.nix       | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/heatmiserv3/default.nix b/pkgs/development/python-modules/heatmiserv3/default.nix
index ee926a0bebbc..f498091e3b03 100644
--- a/pkgs/development/python-modules/heatmiserv3/default.nix
+++ b/pkgs/development/python-modules/heatmiserv3/default.nix
@@ -2,34 +2,38 @@
   appdirs,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
   importlib-resources,
   lib,
-  poetry-core,
   pyserial,
-  pyserial-asyncio,
   pytestCheckHook,
   pyyaml,
 }:
 
 buildPythonPackage rec {
   pname = "heatmiserv3";
-  version = "2.0.3";
+  version = "2.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andylockran";
     repo = "heatmiserV3";
     tag = version;
-    hash = "sha256-Ia0QUMDvuvn2af52lW7ObSQ9MSPNOgWyBuFBnqfYrpM=";
+    hash = "sha256-mwzW52g3Uz7zxL9R5zePDyxMSramEiaiVm6VPlNyNts=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
+
+  pythonRemoveDeps = [
+    # https://github.com/andylockran/heatmiserV3/pull/113
+    "pytest"
+    "pytest-cov"
+  ];
 
   dependencies = [
     appdirs
     importlib-resources
     pyserial
-    pyserial-asyncio
     pyyaml
   ];
 
