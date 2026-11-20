From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.chardet: 6.0.0 -> 7.2.0
Date: Fri, 20 Nov 2026 10:27:24 +0000
Message-ID: <590800.patch.6d140d0264be@nixpkgs.nixlore.dev>
In-Reply-To: <590800@nixpkgs.nixlore.dev>
References: <590800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590800/commits/6d140d0264beb2ba3a435f682283e12fa4262cc6
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chardet/default.nix        | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/chardet/default.nix b/pkgs/development/python-modules/chardet/default.nix
index 1e6bf432037e..b4f4ac25ae5b 100644
--- a/pkgs/development/python-modules/chardet/default.nix
+++ b/pkgs/development/python-modules/chardet/default.nix
@@ -9,19 +9,30 @@
   pytest-xdist,
   pytestCheckHook,
 }:
-
+let
+  test-data = fetchFromGitHub {
+    owner = "chardet";
+    repo = "test-data";
+    tag = "7.7.0";
+    hash = "sha256-JZjRfUb+8a1crXbCxmcT2ZzWvNt+Ln6fM0c18kUrDsY=";
+  };
+in
 buildPythonPackage (finalAttrs: {
   pname = "chardet";
-  version = "6.0.0.post1";
+  version = "7.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chardet";
     repo = "chardet";
     tag = finalAttrs.version;
-    hash = "sha256-7G998L4VRvNiGBBNAxPJB27lI2DtL1lTteowUH2NBDk=";
+    hash = "sha256-AwyQ5+vNMINdkJBHHq8dBa4br3TA4hpYMK9E82zrC6U=";
   };
 
+  patchPhase = ''
+    ln -s ${test-data} tests/data
+  '';
+
   build-system = [
     hatch-vcs
     hatchling
@@ -46,7 +57,7 @@ buildPythonPackage (finalAttrs: {
     description = "Universal encoding detector";
     mainProgram = "chardetect";
     homepage = "https://github.com/chardet/chardet";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ ];
+    license = lib.licenses.bsd0;
+    maintainers = with lib.maintainers; [ cktiel ];
   };
 })
