From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.pyorthanc: 1.23.0 -> 2.0.0
Date: Wed, 18 Nov 2026 03:01:01 +0000
Message-ID: <589737.patch.e396a6ced413@nixpkgs.nixlore.dev>
In-Reply-To: <589737@nixpkgs.nixlore.dev>
References: <589737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589737/commits/e396a6ced413ce49b7194e4756e28c9262aed765
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyorthanc/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyorthanc/default.nix b/pkgs/development/python-modules/pyorthanc/default.nix
index fa5c6af59e15..6076d86429ce 100644
--- a/pkgs/development/python-modules/pyorthanc/default.nix
+++ b/pkgs/development/python-modules/pyorthanc/default.nix
@@ -3,32 +3,30 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
-  httpx,
+  httpx2,
   pydicom,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyorthanc";
-  version = "1.23.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gacou54";
     repo = "pyorthanc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L1vIU6oDZ95lFt2w/TYFpHdmHmDE2XPn10XdEUIlxRQ=";
+    hash = "sha256-Know1ciqeqqVatIik5Sv0t1l3PaWQo6Irl0IMm5+gzc=";
   };
 
   build-system = [ poetry-core ];
 
-  pythonRelaxDeps = [ "pydicom" ];
-
   dependencies = [
-    httpx
+    httpx2
     pydicom
   ];
 
-  doCheck = false; # requires orthanc server (not in Nixpkgs)
+  doCheck = false; # requires running Orthanc server (available as a NixOS module)
 
   pythonImportsCheck = [ "pyorthanc" ];
 
