From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/44] python3Packages.python-glanceclient: build from source, use finalAttrs
Date: Thu, 29 Oct 2026 07:39:23 +0000
Message-ID: <580416.patch.4903625e445a@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/4903625e445ad4213df86071b06167f1169441fc
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-glanceclient/default.nix           | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/python-glanceclient/default.nix b/pkgs/development/python-modules/python-glanceclient/default.nix
index 527f2233a51c..bb86bcbeff3d 100644
--- a/pkgs/development/python-modules/python-glanceclient/default.nix
+++ b/pkgs/development/python-modules/python-glanceclient/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   coreutils,
   setuptools,
   pbr,
@@ -19,20 +19,22 @@
   ddt,
   requests-mock,
 }:
-let
+
+buildPythonPackage (finalAttrs: {
   pname = "python-glanceclient";
   version = "4.13.0";
-in
-buildPythonPackage {
-  inherit pname version;
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "python_glanceclient";
-    inherit version;
-    hash = "sha256-+jNZvIvZPnrryjctr+yOGQA7TB9kSZ4uuCsncdqPpBw=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "python-glanceclient";
+    tag = finalAttrs.version;
+    hash = "sha256-5KwZ5XVosCUFObXaraVPWOO6ZdeMYWO+n2IsUwojFJg=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
   postPatch = ''
     substituteInPlace glanceclient/tests/unit/v1/test_shell.py \
       --replace-fail "/bin/echo" "${lib.getExe' coreutils "echo"}"
@@ -78,4 +80,4 @@ buildPythonPackage {
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
