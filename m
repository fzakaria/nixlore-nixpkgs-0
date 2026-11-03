From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-buildpackage: 0.9.39 -> 0.9.43
Date: Tue, 03 Nov 2026 16:54:19 +0000
Message-ID: <582747.patch.afca8f5d569b@nixpkgs.nixlore.dev>
In-Reply-To: <582747@nixpkgs.nixlore.dev>
References: <582747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582747/commits/afca8f5d569be4108e2c9aedcf84aff6c5c6befe
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/agx/git-buildpackage/compare/debian/0.9.39...debian/0.9.43
---
 pkgs/by-name/gi/git-buildpackage/package.nix | 34 ++++++++++++++++----
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/git-buildpackage/package.nix b/pkgs/by-name/gi/git-buildpackage/package.nix
index 8ae0ae6a627c..59d5f5a07a16 100644
--- a/pkgs/by-name/gi/git-buildpackage/package.nix
+++ b/pkgs/by-name/gi/git-buildpackage/package.nix
@@ -8,30 +8,39 @@
   python3Packages,
 
   # nativeCheckInputs
+  cpio,
   debian-devscripts,
   dpkg,
   gitMinimal,
   gitSetupHook,
+  libzip,
   man,
+  rpm,
+  unzip,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "git-buildpackage";
-  version = "0.9.39";
+  version = "0.9.43";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "agx";
     repo = "git-buildpackage";
     tag = "debian/${finalAttrs.version}";
-    hash = "sha256-glj0WtlZb42wetD5sKHbWvgPOZ/lQofPYtChuk3rie0=";
+    hash = "sha256-UezdxQZu0gcZB479qtmW0F5IFDsi7WRhjl2UI1yhlY0=";
     fetchSubmodules = true;
   };
 
   postPatch = ''
-    substituteInPlace gbp/command_wrappers.py \
-    --replace-fail "/bin/true" "${lib.getExe' coreutils "true"}" \
-    --replace-fail "/bin/false" "${lib.getExe' coreutils "false"}"
+    substituteInPlace gbp/command_wrappers.py gbp/deb/changelog.py \
+      --replace-fail "/bin/true" "${lib.getExe' coreutils "true"}"
+
+    substituteInPlace gbp/deb/__init__.py \
+      --replace-fail "/usr/bin/dpkg" "${lib.getExe dpkg}"
+
+    substituteInPlace tests/test_12_deb.py \
+      --replace-fail "/tmp" "/build"
   '';
 
   build-system = [
@@ -42,21 +51,31 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python-dateutil
     pyyaml
     rpm
+    notify2
+    requests
   ];
 
   pythonImportsCheck = [
     "gbp"
   ];
 
-  # don't add pytest and pytest-cov to setup_requires
-  env.WITHOUT_PYTESTS = true;
+  env = {
+    # don't add pytest and pytest-cov to setup_requires
+    WITHOUT_PYTESTS = true;
+    # fix run of dch in tests
+    DEBEMAIL = "test@example.com";
+  };
 
   nativeCheckInputs = [
+    cpio
     debian-devscripts
     dpkg
     gitMinimal
     gitSetupHook
+    libzip # for zipmerge executable
     man
+    rpm
+    unzip
   ]
   ++ (with python3Packages; [
     pytest-cov-stub
@@ -88,6 +107,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   };
 
   meta = {
+    changelog = "https://github.com/agx/git-buildpackage/blob/${finalAttrs.src.tag}/debian/changelog";
     description = "Suite to help with maintaining Debian packages in Git repositories";
     homepage = "https://honk.sigxcpu.org/piki/projects/git-buildpackage/";
     license = lib.licenses.gpl2Only;
