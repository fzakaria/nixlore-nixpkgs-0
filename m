From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.sphinx-prompt: 1.7.0 -> 1.10.0
Date: Fri, 18 Jul 2025 18:32:51 +0000
Message-ID: <426455.patch.0b713293a9ce@nixpkgs.nixlore.dev>
In-Reply-To: <426455@nixpkgs.nixlore.dev>
References: <426455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426455/commits/0b713293a9ce31f63fe5bf2c9b1015e52ea061ee
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-prompt/default.nix  | 24 ++++---------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-prompt/default.nix b/pkgs/development/python-modules/sphinx-prompt/default.nix
index e549417bbacc..85d73da632b6 100644
--- a/pkgs/development/python-modules/sphinx-prompt/default.nix
+++ b/pkgs/development/python-modules/sphinx-prompt/default.nix
@@ -18,33 +18,22 @@
 
 buildPythonPackage rec {
   pname = "sphinx-prompt";
-  version = "1.7.0"; # read before updating past 1.7.0 https://github.com/sbrunner/sphinx-prompt/issues/398
-  format = "pyproject";
+  version = "1.10.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sbrunner";
     repo = "sphinx-prompt";
     tag = version;
-    hash = "sha256-/XxUSsW8Bowks7P+d6iTlklyMIfTb2otXva/VtRVAkM=";
+    hash = "sha256-JKCTn2YkdyGLvchMT9C61PxjYxuQFzt3SjCE9JvgtVc=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace '"poetry-plugin-tweak-dependencies-version", ' ""
-  '';
-
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
     poetry-dynamic-versioning
   ];
 
-  pythonRelaxDeps = [
-    "docutils"
-    "pygments"
-    "Sphinx"
-  ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     docutils
     pygments
     sphinx
@@ -52,9 +41,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # versions >=1.8.0 cannot be build from source
-  passthru.skipBulkUpdate = true;
-
   meta = with lib; {
     description = "Sphinx extension for creating unselectable prompt";
     homepage = "https://github.com/sbrunner/sphinx-prompt";
