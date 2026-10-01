From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zensical: init at 0.0.62
Date: Thu, 01 Oct 2026 00:47:37 +0000
Message-ID: <568829.patch.3c88bef00f8b@nixpkgs.nixlore.dev>
In-Reply-To: <568829@nixpkgs.nixlore.dev>
References: <568829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568829/commits/3c88bef00f8b701c4bfe815ab01dded461b8e6c7
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ze/zensical/package.nix          | 62 +---------------
 .../python-modules/zensical/default.nix       | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 77 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/development/python-modules/zensical/default.nix

diff --git a/pkgs/by-name/ze/zensical/package.nix b/pkgs/by-name/ze/zensical/package.nix
index 65c85c96aa7c..cd6ebb21796a 100644
--- a/pkgs/by-name/ze/zensical/package.nix
+++ b/pkgs/by-name/ze/zensical/package.nix
@@ -1,61 +1,3 @@
-{
-  lib,
-  fetchPypi,
-  rustPlatform,
-  python3Packages,
-  versionCheckHook,
-}:
+{ python3Packages }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "zensical";
-  version = "0.0.62";
-  pyproject = true;
-
-  # We fetch from PyPi, because GitHub repo does not contain all sources.
-  # The publish process also copies in assets from zensical/ui.
-  # We could combine sources, but then nix-update won't work.
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-JEkTXqwWHrBTvxE435lLGHlOerQg9zlBplumbkOzdhM=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-Ic8dAm55ib4X3fJ0ckOwp1fchpq2t1gN0DRVnrSiXUg=";
-  };
-
-  nativeBuildInputs = with rustPlatform; [
-    maturinBuildHook
-    cargoSetupHook
-  ];
-
-  dependencies = with python3Packages; [
-    click
-    deepmerge
-    jinja2
-    markdown
-    pygments
-    pymdown-extensions
-    pyyaml
-    tomli
-  ];
-
-  nativeCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
-
-  meta = {
-    description = "Static site generator for documentation";
-    longDescription = ''
-      Zensical is a modern static site generator designed to simplify
-      building and maintaining project documentation.  It's built by
-      the creators of Material for MkDocs and shares the same core
-      design principles and philosophy – batteries included, easy to
-      use, with powerful customization options.
-    '';
-    homepage = "https://zensical.org";
-    changelog = "https://github.com/zensical/zensical/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ aljazerzen ];
-    mainProgram = "zensical";
-  };
-})
+python3Packages.toPythonApplication python3Packages.zensical
diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
new file mode 100644
index 000000000000..5ba7f4282d97
--- /dev/null
+++ b/pkgs/development/python-modules/zensical/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+  versionCheckHook,
+
+  # dependencies
+  click,
+  deepmerge,
+  jinja2,
+  markdown,
+  pygments,
+  pymdown-extensions,
+  pyyaml,
+  tomli,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "zensical";
+  version = "0.0.62";
+  pyproject = true;
+
+  # We fetch from PyPi, because GitHub repo does not contain all sources.
+  # The publish process also copies in assets from zensical/ui.
+  # We could combine sources, but then nix-update won't work.
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-JEkTXqwWHrBTvxE435lLGHlOerQg9zlBplumbkOzdhM=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-Ic8dAm55ib4X3fJ0ckOwp1fchpq2t1gN0DRVnrSiXUg=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    maturinBuildHook
+    cargoSetupHook
+  ];
+
+  dependencies = [
+    click
+    deepmerge
+    jinja2
+    markdown
+    pygments
+    pymdown-extensions
+    pyyaml
+    tomli
+  ];
+
+  pythonImportsCheck = [ "zensical" ];
+
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "Static site generator for documentation";
+    longDescription = ''
+      Zensical is a modern static site generator designed to simplify
+      building and maintaining project documentation.  It's built by
+      the creators of Material for MkDocs and shares the same core
+      design principles and philosophy – batteries included, easy to
+      use, with powerful customization options.
+    '';
+    homepage = "https://zensical.org";
+    changelog = "https://github.com/zensical/zensical/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aljazerzen ];
+    mainProgram = "zensical";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index febbc1d6d4a9..904ae78e2fbc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23113,6 +23113,8 @@ self: super: with self; {
 
   zenoh = callPackage ../development/python-modules/zenoh { };
 
+  zensical = callPackage ../development/python-modules/zensical { };
+
   zephyr-python-api = callPackage ../development/python-modules/zephyr-python-api { };
 
   zephyr-test-management = callPackage ../development/python-modules/zephyr-test-management { };
