From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gawd: refactor, use `finalAttrs` pattern, update repo URL
Date: Sun, 15 Feb 2026 09:27:32 +0000
Message-ID: <490609.patch.ea4730307f92@nixpkgs.nixlore.dev>
In-Reply-To: <490609@nixpkgs.nixlore.dev>
References: <490609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490609/commits/ea4730307f92d1e2f35861dd70a09bc39b35aa64
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gawd/default.nix           | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/gawd/default.nix b/pkgs/development/python-modules/gawd/default.nix
index c61eb13f7ecb..227a5faef656 100644
--- a/pkgs/development/python-modules/gawd/default.nix
+++ b/pkgs/development/python-modules/gawd/default.nix
@@ -3,40 +3,38 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  wheel,
   ruamel-yaml,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "gawd";
   version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "pooya-rostami";
+    owner = "sgl-umons";
     repo = "gawd";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-DCcU7vO5VApRsO+ljVs827TrHIfe3R+1/2wgBEcp1+c=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
-    wheel
   ];
 
-  propagatedBuildInputs = [ ruamel-yaml ];
+  dependencies = [ ruamel-yaml ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "gawd" ];
 
   meta = {
-    changelog = "https://github.com/pooya-rostami/gawd/releases/tag/${version}";
+    changelog = "https://github.com/sgl-umons/gawd/releases/tag/${finalAttrs.version}";
     description = "Python library and command-line tool for computing syntactic differences between two GitHub Actions workflow files";
     mainProgram = "gawd";
-    homepage = "https://github.com/pooya-rostami/gawd";
+    homepage = "https://github.com/sgl-umons/gawd";
     license = lib.licenses.lgpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ drupol ];
   };
-}
+})
