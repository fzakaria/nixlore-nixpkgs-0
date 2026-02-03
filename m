From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.python-openstackclient: build from GitHub
Date: Tue, 03 Feb 2026 18:46:37 +0000
Message-ID: <486641.patch.3d959a7868b0@nixpkgs.nixlore.dev>
In-Reply-To: <486641@nixpkgs.nixlore.dev>
References: <486641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486641/commits/3d959a7868b0ccf6176985e28cdaef9be62f7ba5
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-openstackclient/default.nix            | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index 4641d32ffa59..cc7b6d2e6248 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   ddt,
   openstackdocstheme,
   osc-lib,
@@ -37,12 +37,14 @@ buildPythonPackage rec {
   version = "8.3.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "python_openstackclient";
-    inherit version;
-    hash = "sha256-zHsy5F8Lju2SFeAhiuoCUmYZpeewaCsngXaRNK/Xb/g=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "python-openstackclient";
+    tag = version;
+    hash = "sha256-CEz1v4e4NadSZ+qhotFtLB4y/KdhDZbDOohN8D9FB30=";
   };
 
+  env.PBR_VERSION = version;
   build-system = [
     openstackdocstheme
     setuptools
@@ -107,7 +109,8 @@ buildPythonPackage rec {
   meta = {
     description = "OpenStack Command-line Client";
     mainProgram = "openstack";
-    homepage = "https://github.com/openstack/python-openstackclient";
+    homepage = "https://opendev.org/openstack/python-openstackclient";
+    downloadPage = "https://github.com/openstack/python-openstackclient";
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
