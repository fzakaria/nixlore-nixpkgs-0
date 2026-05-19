From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyorthanc: migrate to finalAttrs
Date: Tue, 19 May 2026 06:58:29 +0000
Message-ID: <521834.patch.58072fd90c87@nixpkgs.nixlore.dev>
In-Reply-To: <521834@nixpkgs.nixlore.dev>
References: <521834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521834/commits/58072fd90c873d7202e570f6c1c606de15a650d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyorthanc/default.nix            | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyorthanc/default.nix b/pkgs/development/python-modules/pyorthanc/default.nix
index 6ebe186094c0..fa5c6af59e15 100644
--- a/pkgs/development/python-modules/pyorthanc/default.nix
+++ b/pkgs/development/python-modules/pyorthanc/default.nix
@@ -7,24 +7,21 @@
   pydicom,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyorthanc";
   version = "1.23.0";
-
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gacou54";
     repo = "pyorthanc";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-L1vIU6oDZ95lFt2w/TYFpHdmHmDE2XPn10XdEUIlxRQ=";
   };
 
   build-system = [ poetry-core ];
 
-  pythonRelaxDeps = [
-    "pydicom"
-  ];
+  pythonRelaxDeps = [ "pydicom" ];
 
   dependencies = [
     httpx
@@ -38,8 +35,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library that wraps the Orthanc REST API";
     homepage = "https://github.com/gacou54/pyorthanc";
-    changelog = "https://github.com/gacou54/pyorthanc/releases/tag/${src.tag}";
+    changelog = "https://github.com/gacou54/pyorthanc/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
-}
+})
