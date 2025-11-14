From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fava: move to python3Packages
Date: Fri, 14 Nov 2025 20:56:46 +0000
Message-ID: <461703.patch.207e4d548e5b@nixpkgs.nixlore.dev>
In-Reply-To: <461703@nixpkgs.nixlore.dev>
References: <461703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461703/commits/207e4d548e5b7ce10d9d08ed02950681dd9aa102
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fa/fava/dont-compile-frontend.patch       |  11 --
 pkgs/by-name/fa/fava/package.nix              |  93 ---------------
 .../python-modules/fava/default.nix           | 111 ++++++++++++++++++
 .../fava/dont-compile-frontend.patch          |  11 ++
 pkgs/top-level/python-packages.nix            |   2 +
 5 files changed, 124 insertions(+), 104 deletions(-)
 delete mode 100644 pkgs/by-name/fa/fava/dont-compile-frontend.patch
 delete mode 100644 pkgs/by-name/fa/fava/package.nix
 create mode 100644 pkgs/development/python-modules/fava/default.nix
 create mode 100644 pkgs/development/python-modules/fava/dont-compile-frontend.patch

diff --git a/pkgs/by-name/fa/fava/dont-compile-frontend.patch b/pkgs/by-name/fa/fava/dont-compile-frontend.patch
deleted file mode 100644
index 11996cbf7bcd..000000000000
--- a/pkgs/by-name/fa/fava/dont-compile-frontend.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/_build_backend.py
-+++ b/_build_backend.py
-@@ -87,7 +87,7 @@
- 
- def _build_fava() -> None:
-     """Run the build steps for Fava."""
--    _compile_frontend()
-+    # _compile_frontend()
-     _compile_translations()
- 
- 
diff --git a/pkgs/by-name/fa/fava/package.nix b/pkgs/by-name/fa/fava/package.nix
deleted file mode 100644
index 9dc0fcad61b4..000000000000
--- a/pkgs/by-name/fa/fava/package.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  python3Packages,
-  buildNpmPackage,
-  fetchFromGitHub,
-  stdenv,
-}:
-let
-  src = buildNpmPackage (finalAttrs: {
-    pname = "fava-frontend";
-    version = "1.30.7";
-
-    src = fetchFromGitHub {
-      owner = "beancount";
-      repo = "fava";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-gO6eJIFp/yWAXFWhUcqkkfk2pA8/vyTxgPRPBmv4a6Q=";
-    };
-    sourceRoot = "${finalAttrs.src.name}/frontend";
-
-    npmDepsHash = "sha256-cXIhEzYFpLOxUEY7lhTWW7R3/ptkx7hB9K92Fd2m1Ng=";
-    makeCacheWritable = true;
-
-    preBuild = ''
-      chmod -R u+w ..
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      cp -R .. $out
-      runHook postInstall
-    '';
-  });
-in
-python3Packages.buildPythonApplication {
-  pname = "fava";
-  inherit (src) version;
-  pyproject = true;
-
-  inherit src;
-
-  patches = [ ./dont-compile-frontend.patch ];
-
-  postPatch = ''
-    substituteInPlace tests/test_cli.py \
-      --replace-fail '"fava"' '"${placeholder "out"}/bin/fava"'
-  '';
-
-  build-system = [ python3Packages.setuptools-scm ];
-
-  dependencies = with python3Packages; [
-    babel
-    beancount
-    beangulp
-    beanquery
-    cheroot
-    click
-    flask
-    flask-babel
-    jinja2
-    markdown2
-    ply
-    simplejson
-    werkzeug
-    watchfiles
-  ];
-
-  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
-
-  # tests/test_cli.py
-  __darwinAllowLocalNetworking = true;
-
-  # flaky, fails only on ci
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [ "tests/test_core_watcher.py" ];
-
-  env = {
-    # Disable some tests when building with beancount2
-    SNAPSHOT_IGNORE = lib.versions.major python3Packages.beancount.version == "2";
-  };
-
-  meta = {
-    description = "Web interface for beancount";
-    mainProgram = "fava";
-    homepage = "https://beancount.github.io/fava";
-    changelog = "https://beancount.github.io/fava/changelog.html";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      bhipple
-      prince213
-      sigmanificient
-    ];
-  };
-}
diff --git a/pkgs/development/python-modules/fava/default.nix b/pkgs/development/python-modules/fava/default.nix
new file mode 100644
index 000000000000..ef71e0884464
--- /dev/null
+++ b/pkgs/development/python-modules/fava/default.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  buildPythonPackage,
+  buildNpmPackage,
+  fetchFromGitHub,
+  stdenv,
+  babel,
+  beancount,
+  beangulp,
+  beanquery,
+  cheroot,
+  click,
+  flask,
+  flask-babel,
+  jinja2,
+  markdown2,
+  ply,
+  pytestCheckHook,
+  setuptools-scm,
+  simplejson,
+  watchfiles,
+  werkzeug,
+}:
+let
+  src = buildNpmPackage (finalAttrs: {
+    pname = "fava-frontend";
+    version = "1.30.7";
+
+    src = fetchFromGitHub {
+      owner = "beancount";
+      repo = "fava";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-gO6eJIFp/yWAXFWhUcqkkfk2pA8/vyTxgPRPBmv4a6Q=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/frontend";
+
+    npmDepsHash = "sha256-cXIhEzYFpLOxUEY7lhTWW7R3/ptkx7hB9K92Fd2m1Ng=";
+    makeCacheWritable = true;
+
+    preBuild = ''
+      chmod -R u+w ..
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -R .. $out
+      runHook postInstall
+    '';
+  });
+in
+buildPythonPackage {
+  pname = "fava";
+  inherit (src) version;
+  pyproject = true;
+
+  inherit src;
+
+  patches = [ ./dont-compile-frontend.patch ];
+
+  postPatch = ''
+    substituteInPlace tests/test_cli.py \
+      --replace-fail '"fava"' '"${placeholder "out"}/bin/fava"'
+  '';
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    babel
+    beancount
+    beangulp
+    beanquery
+    cheroot
+    click
+    flask
+    flask-babel
+    jinja2
+    markdown2
+    ply
+    simplejson
+    werkzeug
+    watchfiles
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "fava" ];
+
+  # tests/test_cli.py
+  __darwinAllowLocalNetworking = true;
+
+  # flaky, fails only on ci
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [ "tests/test_core_watcher.py" ];
+
+  env = {
+    # Disable some tests when building with beancount2
+    SNAPSHOT_IGNORE = lib.versions.major beancount.version == "2";
+  };
+
+  meta = {
+    description = "Web interface for beancount";
+    mainProgram = "fava";
+    homepage = "https://beancount.github.io/fava";
+    changelog = "https://beancount.github.io/fava/changelog.html";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      bhipple
+      prince213
+      sigmanificient
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/fava/dont-compile-frontend.patch b/pkgs/development/python-modules/fava/dont-compile-frontend.patch
new file mode 100644
index 000000000000..11996cbf7bcd
--- /dev/null
+++ b/pkgs/development/python-modules/fava/dont-compile-frontend.patch
@@ -0,0 +1,11 @@
+--- a/_build_backend.py
++++ b/_build_backend.py
+@@ -87,7 +87,7 @@
+ 
+ def _build_fava() -> None:
+     """Run the build steps for Fava."""
+-    _compile_frontend()
++    # _compile_frontend()
+     _compile_translations()
+ 
+ 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb82560f6b42..e528c484922a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5202,6 +5202,8 @@ self: super: with self; {
 
   faust-cchardet = callPackage ../development/python-modules/faust-cchardet { };
 
+  fava = callPackage ../development/python-modules/fava { };
+
   favicon = callPackage ../development/python-modules/favicon { };
 
   fe25519 = callPackage ../development/python-modules/fe25519 { };
