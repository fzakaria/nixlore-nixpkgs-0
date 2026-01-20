From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.hydra-joblib-launcher: disable on python>=3.14
Date: Tue, 20 Jan 2026 12:22:04 +0000
Message-ID: <481936.patch.78aca25a8091@nixpkgs.nixlore.dev>
In-Reply-To: <481936@nixpkgs.nixlore.dev>
References: <481936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481936/commits/78aca25a8091c36d9e3818e9c89ad8e92d7c0f54
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hydra-joblib-launcher/default.nix               | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/hydra-joblib-launcher/default.nix b/pkgs/development/python-modules/hydra-joblib-launcher/default.nix
index a110ecec96f0..33ccb24a6cd2 100644
--- a/pkgs/development/python-modules/hydra-joblib-launcher/default.nix
+++ b/pkgs/development/python-modules/hydra-joblib-launcher/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -14,20 +14,23 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "hydra-joblib-launcher";
   pyproject = true;
 
   inherit (hydra-core) version src;
 
-  sourceRoot = "${src.name}/plugins/hydra_joblib_launcher";
+  # _pickle.PicklingError: Could not pickle the task to send it to the workers
+  disabled = pythonAtLeast "3.14";
+
+  sourceRoot = "${finalAttrs.src.name}/plugins/hydra_joblib_launcher";
 
   # get rid of deprecated "read_version" dependency, no longer in Nixpkgs:
   postPatch = ''
     substituteInPlace pyproject.toml --replace-fail ', "read-version"' ""
     substituteInPlace setup.py  \
       --replace-fail 'from read_version import read_version' ""  \
-      --replace-fail 'version=read_version("hydra_plugins/hydra_joblib_launcher", "__init__.py"),' 'version="${version}",'
+      --replace-fail 'version=read_version("hydra_plugins/hydra_joblib_launcher", "__init__.py"),' 'version="${finalAttrs.version}",'
   '';
 
   build-system = [
@@ -52,4 +55,4 @@ buildPythonPackage rec {
     homepage = "https://hydra.cc/docs/plugins/joblib_launcher";
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
-}
+})
