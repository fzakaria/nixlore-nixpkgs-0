From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.scikit-learn: migrate to finalAttrs
Date: Tue, 18 Aug 2026 19:11:57 +0000
Message-ID: <554025.patch.01f2e3c5a53a@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/01f2e3c5a53aad552f42c659a379e0563601f493
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-learn/default.nix        | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index ffadf1d63e3e..3047ad1bbc30 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -23,14 +23,14 @@
   threadpoolctl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "scikit-learn";
   version = "1.9.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "scikit_learn";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-iDMmaYnTpREBeKn64weDZ1Rgck0OHvsTsUkB0sZgxVc=";
   };
 
@@ -52,7 +52,7 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace meson.build --replace-fail \
       "run_command('sklearn/_build_utils/version.py', check: true).stdout().strip()," \
-      "'${version}',"
+      "'${finalAttrs.version}',"
     substituteInPlace pyproject.toml \
       --replace-fail "meson-python>=0.17.1,<0.20.0" meson-python \
       --replace-fail "numpy>=2,<2.5.0" numpy \
@@ -133,13 +133,13 @@ buildPythonPackage rec {
     description = "Set of python modules for machine learning and data mining";
     changelog =
       let
-        major = lib.versions.major version;
-        minor = lib.versions.minor version;
-        dashVer = lib.replaceStrings [ "." ] [ "-" ] version;
+        major = lib.versions.major finalAttrs.version;
+        minor = lib.versions.minor finalAttrs.version;
+        dashVer = lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version;
       in
       "https://scikit-learn.org/stable/whats_new/v${major}.${minor}.html#version-${dashVer}";
     homepage = "https://scikit-learn.org";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ davhau ];
   };
-}
+})
