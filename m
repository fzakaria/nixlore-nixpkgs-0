From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moocore: 0.1.10 -> 0.2.0
Date: Wed, 14 Jan 2026 06:53:18 +0000
Message-ID: <479947.patch.09a901c20aae@nixpkgs.nixlore.dev>
In-Reply-To: <479947@nixpkgs.nixlore.dev>
References: <479947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479947/commits/09a901c20aaee597b1b68834dd94a5ce55422c25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moocore/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/moocore/default.nix b/pkgs/development/python-modules/moocore/default.nix
index e349a345a300..d83f3ed3ddd8 100644
--- a/pkgs/development/python-modules/moocore/default.nix
+++ b/pkgs/development/python-modules/moocore/default.nix
@@ -16,19 +16,19 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "moocore";
-  version = "0.1.10";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "multi-objective";
     repo = "moocore";
-    tag = "v${version}";
-    hash = "sha256-ByWQpd2QuagctTeoO5BIyYiI2bSlEPzNht4ciWCCJtM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a0UA06no7pZd+8WQIUUrB5u87T3PoPv7dldBChEh4bw=";
   };
 
-  sourceRoot = "${src.name}/python";
+  sourceRoot = "${finalAttrs.src.name}/python";
 
   build-system = [
     cffi
@@ -59,4 +59,4 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
