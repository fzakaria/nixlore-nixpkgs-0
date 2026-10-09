From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/64] macs2: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:55:41 +0000
Message-ID: <572090.patch.0ce4130294b4@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/0ce4130294b498aca6b523d6bc62300df04b81b6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macs2/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ma/macs2/package.nix b/pkgs/by-name/ma/macs2/package.nix
index bfe64f51d3ae..c1424353a80b 100644
--- a/pkgs/by-name/ma/macs2/package.nix
+++ b/pkgs/by-name/ma/macs2/package.nix
@@ -7,14 +7,14 @@
 
 # pin python311 because macs2 does not support python 3.12
 # https://github.com/macs3-project/MACS/issues/598#issuecomment-1812622572
-python311.pkgs.buildPythonPackage rec {
+python311.pkgs.buildPythonPackage (finalAttrs: {
   pname = "macs2";
   version = "2.2.9.1";
   pyproject = true;
 
   src = fetchPypi {
-    pname = lib.toUpper pname;
-    inherit version;
+    pname = "MACS2";
+    inherit (finalAttrs) version;
     hash = "sha256-jVa8N/uCP8Y4fXgTjOloQFxUoKjNl3ZoJwX9CYMlLRY=";
   };
 
@@ -43,9 +43,8 @@ python311.pkgs.buildPythonPackage rec {
     unittestCheckHook
   ];
 
-  unittestFlagsArray = [
-    "-s"
-    "test"
+  unittestFlags = [
+    "--start-directory=test"
   ];
 
   pythonImportsCheck = [ "MACS2" ];
@@ -54,8 +53,8 @@ python311.pkgs.buildPythonPackage rec {
     description = "Model-based Analysis for ChIP-Seq";
     mainProgram = "macs2";
     homepage = "https://github.com/macs3-project/MACS/";
-    changelog = "https://github.com/macs3-project/MACS/releases/tag/v${version}";
+    changelog = "https://github.com/macs3-project/MACS/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
