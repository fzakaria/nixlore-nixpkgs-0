From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] autokey: enable tests
Date: Thu, 30 Apr 2026 03:29:14 +0000
Message-ID: <514936.patch.332d9470c800@nixpkgs.nixlore.dev>
In-Reply-To: <514936@nixpkgs.nixlore.dev>
References: <514936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514936/commits/332d9470c80016d1a12f83372e1332d70d6adf65
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autokey/package.nix | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autokey/package.nix b/pkgs/by-name/au/autokey/package.nix
index 6f8fea107ee3..99e85f089f4b 100644
--- a/pkgs/by-name/au/autokey/package.nix
+++ b/pkgs/by-name/au/autokey/package.nix
@@ -26,8 +26,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-d1WJLqkdC7QgzuYdnxYhajD3DtCpgceWCAxGrk0KKew=";
   };
 
-  # Tests appear to be broken with import errors within the project structure
-  doCheck = false;
+  postPatch = ''
+    # pyrcc5 embeds resource mtimes; preserve normalized source mtimes for reproducible wheels.
+    substituteInPlace setup.py \
+      --replace-fail "shutil.copy(str(icon), str(target_directory))" \
+        "shutil.copy2(str(icon), str(target_directory))"
+  '';
 
   nativeBuildInputs = [
     wrapGAppsHook3
@@ -44,6 +48,22 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools
   ];
 
+  nativeCheckInputs = with python3Packages; [
+    pyqt5
+    pyhamcrest
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  disabledTestPaths = [
+    # Runs `git describe` during test collection.
+    "tests/test_common.py"
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
   dependencies = with python3Packages; [
     dbus-python
     pyinotify
