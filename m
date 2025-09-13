From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.datalad-next: 1.5.0 -> 0.unstable-2025-07-04
Date: Sat, 13 Sep 2025 07:54:20 +0000
Message-ID: <442567.patch.1e283c758c37@nixpkgs.nixlore.dev>
In-Reply-To: <442567@nixpkgs.nixlore.dev>
References: <442567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442567/commits/1e283c758c37acbc7bc04d8e5cbe9c9712fd565c
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes build error with setuptools

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 .../python-modules/datalad-next/default.nix   | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
index f1a1d09d5a26..6c754028a60c 100644
--- a/pkgs/development/python-modules/datalad-next/default.nix
+++ b/pkgs/development/python-modules/datalad-next/default.nix
@@ -13,34 +13,32 @@
   psutil,
   pytestCheckHook,
   pythonAtLeast,
-  setuptools,
+  hatchling,
+  hatch-vcs,
   unzip,
-  versioneer,
   webdavclient3,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "datalad-next";
-  version = "1.5.0";
+  version = "1.5.0-unstable-2025-07-04";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "datalad";
     repo = "datalad-next";
-    tag = version;
-    hash = "sha256-fqP6nG2ncDRg48kvlsmPjNBOzfQp9+7wTcGvsYVrRzA=";
+    rev = "2d2b1526c1e396964dd3ffdbb37597adefe7682d";
+    hash = "sha256-47cRxaxOGzR6hDfiW2hS3MNHp2aP9rxtWNxV+33PPfs=";
   };
 
-  postPatch = ''
-    # Remove vendorized versioneer.py
-    rm versioneer.py
-  '';
-
   nativeBuildInputs = [ git ];
 
+  # our version does not comply with PEP440
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = "1.5.0.dev0";
+
   build-system = [
-    setuptools
-    versioneer
+    hatchling
+    hatch-vcs
   ];
 
   dependencies = [
@@ -97,6 +95,8 @@ buildPythonPackage rec {
     "test_compressed_file_stay_compressed"
     "test_ls_file_collection_tarfile"
     "test_iter_tar"
+    "test_delete_method"
+    "test_delete_timeout"
   ]
   ++ lib.optionals (pythonAtLeast "3.13") [
     # RuntimeError
