From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stringzilla: init as standalone library from python package
Date: Fri, 05 Jun 2026 11:50:27 +0000
Message-ID: <528372.patch.7d50d278418d@nixpkgs.nixlore.dev>
In-Reply-To: <528372@nixpkgs.nixlore.dev>
References: <528372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528372/commits/7d50d278418d6fbdf6520593fd7bdabcce3e1544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stringzilla/package.nix       | 57 +++++++++++++++++++
 .../python-modules/stringzilla/default.nix    | 30 ++++------
 2 files changed, 67 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/st/stringzilla/package.nix

diff --git a/pkgs/by-name/st/stringzilla/package.nix b/pkgs/by-name/st/stringzilla/package.nix
new file mode 100644
index 000000000000..ec1a264c9911
--- /dev/null
+++ b/pkgs/by-name/st/stringzilla/package.nix
@@ -0,0 +1,57 @@
+{
+  fetchFromGitHub,
+  cmake,
+  forkunion,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stringzilla";
+  version = "4.6.1";
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ashvardanian";
+    repo = "stringzilla";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yAxHOcxS4YYX0lvKwUExIBFBM5RDyFgeW9QA0WZBthA=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "-Werror;" ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    forkunion
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "STRINGZILLA_INSTALL" true)
+    (lib.cmakeBool "STRINGZILLA_BUILD_TEST" true)
+  ];
+
+  meta = {
+    changelog = "https://github.com/ashvardanian/StringZilla/releases/tag/${finalAttrs.src.tag}";
+    description = "SIMD-accelerated string search, sort, hashes, fingerprints, & edit distances";
+    homepage = "https://github.com/ashvardanian/stringzilla";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      aciceri
+      dotlambda
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/stringzilla/default.nix b/pkgs/development/python-modules/stringzilla/default.nix
index a1caba5b81f7..198243c12c74 100644
--- a/pkgs/development/python-modules/stringzilla/default.nix
+++ b/pkgs/development/python-modules/stringzilla/default.nix
@@ -1,25 +1,16 @@
 {
   buildPythonPackage,
-  fetchFromGitHub,
-  lib,
   numpy,
+  pkgs,
   pytest-repeat,
   pytestCheckHook,
   setuptools,
 }:
 
-buildPythonPackage rec {
-  pname = "stringzilla";
-  version = "4.6.1";
+buildPythonPackage {
+  inherit (pkgs.stringzilla) pname version src;
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "ashvardanian";
-    repo = "stringzilla";
-    tag = "v${version}";
-    hash = "sha256-yAxHOcxS4YYX0lvKwUExIBFBM5RDyFgeW9QA0WZBthA=";
-  };
-
   build-system = [
     setuptools
   ];
@@ -35,13 +26,12 @@ buildPythonPackage rec {
   enabledTestPaths = [ "scripts/test_stringzilla.py" ];
 
   meta = {
-    changelog = "https://github.com/ashvardanian/StringZilla/releases/tag/${src.tag}";
-    description = "SIMD-accelerated string search, sort, hashes, fingerprints, & edit distances";
-    homepage = "https://github.com/ashvardanian/stringzilla";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      aciceri
-      dotlambda
-    ];
+    inherit (pkgs.stringzilla.meta)
+      changelog
+      description
+      homepage
+      license
+      maintainers
+      ;
   };
 }
