From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zpp: 1.1.0 -> 1.1.1
Date: Mon, 02 Feb 2026 08:59:17 +0000
Message-ID: <486202.patch.1e4df9118dc3@nixpkgs.nixlore.dev>
In-Reply-To: <486202@nixpkgs.nixlore.dev>
References: <486202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486202/commits/1e4df9118dc38fe3cad7fff14bba85137236d42a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zpp/default.nix            | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/zpp/default.nix b/pkgs/development/python-modules/zpp/default.nix
index 507a84376af8..ebec15fe33a3 100644
--- a/pkgs/development/python-modules/zpp/default.nix
+++ b/pkgs/development/python-modules/zpp/default.nix
@@ -3,27 +3,30 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  testers,
-  zpp,
+  versionCheckHook,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zpp";
-  version = "1.1.0";
-
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jbigot";
     repo = "zpp";
-    tag = version;
-    hash = "sha256-Jvh80TfOonZ57lb+4PulVOUKi9Y74nplIcrPzlUPw3M=";
+    tag = finalAttrs.version;
+    hash = "sha256-P1wrhyFU6VMlmvxOITrPd3F3dnd1tY53gt4SBo7UNiA=";
   };
 
+  postPatch = ''
+    substituteInPlace zpp/version.py \
+      --replace-fail "1.1.0" "1.1.1"
+  '';
+
   build-system = [ setuptools ];
 
-  passthru = {
-    tests.version = testers.testVersion { package = zpp; };
-  };
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
 
   meta = {
     description = "'Z' pre-processor, the last preprocessor you'll ever need";
@@ -32,4 +35,4 @@ buildPythonPackage rec {
     mainProgram = "zpp";
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
