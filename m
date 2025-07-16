From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/34] validatePkgConfig: move to by-name
Date: Wed, 16 Jul 2025 20:24:47 +0000
Message-ID: <425903.patch.211abdb2e01a@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/211abdb2e01a95c49ef797159fae07aeb0ab89bf
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/validate-pkg-config.sh         | 18 ------------------
 pkgs/by-name/va/validatePkgConfig/hook.sh      | 18 ++++++++++++++++++
 pkgs/by-name/va/validatePkgConfig/package.nix  | 13 +++++++++++++
 pkgs/top-level/all-packages.nix                |  8 --------
 4 files changed, 31 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/validate-pkg-config.sh
 create mode 100644 pkgs/by-name/va/validatePkgConfig/hook.sh
 create mode 100644 pkgs/by-name/va/validatePkgConfig/package.nix

diff --git a/pkgs/build-support/setup-hooks/validate-pkg-config.sh b/pkgs/build-support/setup-hooks/validate-pkg-config.sh
deleted file mode 100644
index c212a1f5301a..000000000000
--- a/pkgs/build-support/setup-hooks/validate-pkg-config.sh
+++ /dev/null
@@ -1,18 +0,0 @@
-# This setup hook validates each pkgconfig file in each output.
-
-fixupOutputHooks+=(_validatePkgConfig)
-
-_validatePkgConfig() {
-    local bail=0
-    for pc in $(find "$prefix" -name '*.pc'); do
-        # Do not fail immediately. It's nice to see all errors when
-        # there are multiple pkgconfig files.
-        if ! $PKG_CONFIG --validate "$pc"; then
-            bail=1
-        fi
-    done
-
-    if [ $bail -eq 1 ]; then
-        exit 1
-    fi
-}
diff --git a/pkgs/by-name/va/validatePkgConfig/hook.sh b/pkgs/by-name/va/validatePkgConfig/hook.sh
new file mode 100644
index 000000000000..c212a1f5301a
--- /dev/null
+++ b/pkgs/by-name/va/validatePkgConfig/hook.sh
@@ -0,0 +1,18 @@
+# This setup hook validates each pkgconfig file in each output.
+
+fixupOutputHooks+=(_validatePkgConfig)
+
+_validatePkgConfig() {
+    local bail=0
+    for pc in $(find "$prefix" -name '*.pc'); do
+        # Do not fail immediately. It's nice to see all errors when
+        # there are multiple pkgconfig files.
+        if ! $PKG_CONFIG --validate "$pc"; then
+            bail=1
+        fi
+    done
+
+    if [ $bail -eq 1 ]; then
+        exit 1
+    fi
+}
diff --git a/pkgs/by-name/va/validatePkgConfig/package.nix b/pkgs/by-name/va/validatePkgConfig/package.nix
new file mode 100644
index 000000000000..a46c6c475f16
--- /dev/null
+++ b/pkgs/by-name/va/validatePkgConfig/package.nix
@@ -0,0 +1,13 @@
+{
+  makeSetupHook,
+  findutils,
+  pkg-config,
+}:
+
+makeSetupHook {
+  name = "validate-pkg-config";
+  propagatedBuildInputs = [
+    findutils
+    pkg-config
+  ];
+} ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26a7667ec52f..681e7b8202b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -818,14 +818,6 @@ with pkgs;
     name = "separate-debug-info-hook";
   } ../build-support/setup-hooks/separate-debug-info.sh;
 
-  validatePkgConfig = makeSetupHook {
-    name = "validate-pkg-config";
-    propagatedBuildInputs = [
-      findutils
-      pkg-config
-    ];
-  } ../build-support/setup-hooks/validate-pkg-config.sh;
-
   #package writers
   writers = callPackage ../build-support/writers { };
 
