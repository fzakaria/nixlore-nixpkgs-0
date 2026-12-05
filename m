From: "Pinguin" <linux@cj-k.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molecule: 26.8.0 -> 26.12.0, refactor
Date: Sat, 05 Dec 2026 22:18:11 +0000
Message-ID: <598120.patch.77674feac085@nixpkgs.nixlore.dev>
In-Reply-To: <598120@nixpkgs.nixlore.dev>
References: <598120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598120/commits/77674feac085ca95bedd1da9d897ba672f34977f
X-GitHub-Login: JohannesKleine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/molecule/default.nix       | 38 ++++++++++---------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
index 89ec916c4d65..7f9a736c9717 100644
--- a/pkgs/development/python-modules/molecule/default.nix
+++ b/pkgs/development/python-modules/molecule/default.nix
@@ -3,13 +3,16 @@
   ansible-compat,
   ansible-core,
   buildPythonPackage,
-  click-help-colors,
+  click,
   enrich,
-  fetchPypi,
+  fetchFromGitHub,
+  jinja2,
   jsonschema,
   molecule,
+  molecule-plugins,
   packaging,
   pluggy,
+  pyyaml,
   rich,
   setuptools,
   setuptools-scm,
@@ -17,35 +20,36 @@
   wcmatch,
   withPlugins ? true,
   writableTmpDirAsHomeHook,
-  molecule-plugins,
-  yamllint,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "molecule";
-  version = "26.8.0";
+  version = "26.12.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-UGoKBBZoP05ASkLOjFapgM2Tt8gCJYIiwalzaw9Ow3w=";
+  src = fetchFromGitHub {
+    owner = "ansible";
+    repo = "molecule";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bpX8CJbFDzPw+20ctW8xL7JZ2Q+Fxd3sQi9FOZXaSLc=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     ansible-compat
     ansible-core
-    click-help-colors
+    click
     enrich
+    jinja2
     jsonschema
     packaging
     pluggy
+    pyyaml
     rich
-    yamllint
     wcmatch
   ]
   ++ lib.optional withPlugins molecule-plugins;
@@ -58,7 +62,7 @@ buildPythonPackage rec {
   passthru.tests.version =
     (testers.testVersion {
       package = molecule;
-      command = "PY_COLORS=0 ${pname} --version";
+      command = "PY_COLORS=0 ${finalAttrs.pname} --version";
     }).overrideAttrs
       (old: {
         # workaround the error: Permission denied: '/homeless-shelter'
@@ -67,10 +71,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Aids in the development and testing of Ansible roles";
-    homepage = "https://github.com/ansible-community/molecule";
-    changelog = "https://github.com/ansible/molecule/releases/tag/v${version}";
+    homepage = "https://github.com/ansible/molecule";
+    changelog = "https://github.com/ansible/molecule/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "molecule";
   };
-}
+})
