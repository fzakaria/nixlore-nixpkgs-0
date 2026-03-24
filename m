From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.greenplanet-energy-api: 0.1.8 -> 0.1.10
Date: Tue, 24 Mar 2026 19:40:47 +0000
Message-ID: <503130.patch.0c3090038d61@nixpkgs.nixlore.dev>
In-Reply-To: <503130@nixpkgs.nixlore.dev>
References: <503130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503130/commits/0c3090038d6170eb9b4d1d5973066f494ab5d6f0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/petschni/greenplanet-energy-api/compare/v0.1.8...v0.1.10

Changelog: https://github.com/petschni/greenplanet-energy-api/releases/tag/v0.1.10
---
 .../python-modules/greenplanet-energy-api/default.nix    | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/greenplanet-energy-api/default.nix b/pkgs/development/python-modules/greenplanet-energy-api/default.nix
index 5aa98eb06ffb..c885c2c9fb62 100644
--- a/pkgs/development/python-modules/greenplanet-energy-api/default.nix
+++ b/pkgs/development/python-modules/greenplanet-energy-api/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "greenplanet-energy-api";
-  version = "0.1.8";
+  version = "0.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "petschni";
     repo = "greenplanet-energy-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ffmb4UUVfFhSNAy3Fq+3ERYSfD09JnrR8rKUV0sXjNI=";
+    hash = "sha256-2Maz/deWoHO92ed+k7EqJg6KhdARHl46IN/d/6E3W8E=";
   };
 
   build-system = [ setuptools ];
@@ -35,6 +35,11 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # connects to mein.green-planet-energy.de
+    "test_get_electricity_prices_timeout"
+  ];
+
   pythonImportsCheck = [ "greenplanet_energy_api" ];
 
   meta = {
