From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.doorbirdpy: 3.0.8 -> 3.0.9
Date: Wed, 24 Sep 2025 18:13:12 +0000
Message-ID: <445852.patch.57c2b815d728@nixpkgs.nixlore.dev>
In-Reply-To: <445852@nixpkgs.nixlore.dev>
References: <445852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445852/commits/57c2b815d7287c89d38aeb999e2fc4375050b753
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/klikini/doorbirdpy/-/compare/refs/tags/3.0.8...3.0.9

Changelog: https://gitlab.com/klikini/doorbirdpy/-/tags/3.0.9
---
 .../python-modules/doorbirdpy/default.nix      | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/doorbirdpy/default.nix b/pkgs/development/python-modules/doorbirdpy/default.nix
index 1c6034c8e2e4..6b61c571a75f 100644
--- a/pkgs/development/python-modules/doorbirdpy/default.nix
+++ b/pkgs/development/python-modules/doorbirdpy/default.nix
@@ -12,18 +12,22 @@
 
 buildPythonPackage rec {
   pname = "doorbirdpy";
-  version = "3.0.8";
+  version = "3.0.9";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "klikini";
     repo = "doorbirdpy";
-    rev = "refs/tags/${version}";
-    hash = "sha256-UayXJhfiiwB2aXCa5V1U/LnNiV7KX4lpIG9hNG6iCm0=";
+    tag = version;
+    hash = "sha256-aa7u4x0WAFvCKPPGKJiZA/DYKKCa+xqabHxDMPxEbgo=";
   };
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "tenacity"
+  ];
+
   dependencies = [
     aiohttp
     tenacity
@@ -37,11 +41,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "doorbirdpy" ];
 
-  meta = with lib; {
-    changelog = "https://gitlab.com/klikini/doorbirdpy/-/tags/${version}";
+  meta = {
+    changelog = "https://gitlab.com/klikini/doorbirdpy/-/tags/${src.tag}";
     description = "Python wrapper for the DoorBird LAN API";
     homepage = "https://gitlab.com/klikini/doorbirdpy";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dotlambda ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
