From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/31] nix-update-source: move to by-name
Date: Thu, 21 Aug 2025 08:34:18 +0000
Message-ID: <435514.patch.66beef4e3307@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/66beef4e3307ebfef972c7ff3740d45901f1a094
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-update-source/package.nix | 79 +++++++++++++++++++
 .../nix-update-source/default.nix             | 79 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 79 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/ni/nix-update-source/package.nix
 delete mode 100644 pkgs/tools/package-management/nix-update-source/default.nix

diff --git a/pkgs/by-name/ni/nix-update-source/package.nix b/pkgs/by-name/ni/nix-update-source/package.nix
new file mode 100644
index 000000000000..2e57d68dd1a3
--- /dev/null
+++ b/pkgs/by-name/ni/nix-update-source/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  pkgs,
+  fetchFromGitHub,
+  python3Packages,
+  nix-prefetch-scripts,
+  runtimeShell,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "nix-update-source";
+  version = "0.7.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    hash = "sha256-+49Yb+rZ3CzFnwEpwj5xrcMUVBiYOJtCk9YeZ15IM/U=";
+    owner = "timbertson";
+    repo = "nix-update-source";
+    rev = "version-${version}";
+  };
+
+  propagatedBuildInputs = [ nix-prefetch-scripts ];
+
+  doCheck = false;
+
+  passthru = {
+    # NOTE: `fetch` should not be used within nixpkgs because it
+    # uses a non-idiomatic structure. It is provided for use by
+    # out-of-tree nix derivations.
+    fetch =
+      path:
+      let
+        fetchers = {
+          # whitelist of allowed fetchers
+          inherit (pkgs) fetchgit fetchurl fetchFromGitHub;
+        };
+        json = lib.importJSON path;
+        fetchFn = builtins.getAttr json.fetch.fn fetchers;
+        src = fetchFn json.fetch.args;
+      in
+      json
+      // json.fetch
+      // {
+        inherit src;
+        overrideSrc =
+          drv:
+          lib.overrideDerivation drv (orig: {
+            inherit src;
+          });
+      };
+
+    updateScript = [
+      runtimeShell
+      "-c"
+      ''
+        set -e
+        echo
+        cd ${toString ./.}
+        ${pkgs.nix-update-source}/bin/nix-update-source \
+          --prompt version \
+          --replace-attr version \
+          --set owner timbertson \
+          --set repo nix-update-source \
+          --set type fetchFromGitHub \
+          --set rev 'version-{version}' \
+          --nix-literal rev 'version-''${version}'\
+          --modify-nix default.nix
+      ''
+    ];
+  };
+
+  meta = {
+    homepage = "https://github.com/timbertson/nix-update-source";
+    description = "Utility to automate updating of nix derivation sources";
+    maintainers = with lib.maintainers; [ timbertson ];
+    license = lib.licenses.mit;
+    mainProgram = "nix-update-source";
+  };
+}
diff --git a/pkgs/tools/package-management/nix-update-source/default.nix b/pkgs/tools/package-management/nix-update-source/default.nix
deleted file mode 100644
index 2e57d68dd1a3..000000000000
--- a/pkgs/tools/package-management/nix-update-source/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  lib,
-  pkgs,
-  fetchFromGitHub,
-  python3Packages,
-  nix-prefetch-scripts,
-  runtimeShell,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "nix-update-source";
-  version = "0.7.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    hash = "sha256-+49Yb+rZ3CzFnwEpwj5xrcMUVBiYOJtCk9YeZ15IM/U=";
-    owner = "timbertson";
-    repo = "nix-update-source";
-    rev = "version-${version}";
-  };
-
-  propagatedBuildInputs = [ nix-prefetch-scripts ];
-
-  doCheck = false;
-
-  passthru = {
-    # NOTE: `fetch` should not be used within nixpkgs because it
-    # uses a non-idiomatic structure. It is provided for use by
-    # out-of-tree nix derivations.
-    fetch =
-      path:
-      let
-        fetchers = {
-          # whitelist of allowed fetchers
-          inherit (pkgs) fetchgit fetchurl fetchFromGitHub;
-        };
-        json = lib.importJSON path;
-        fetchFn = builtins.getAttr json.fetch.fn fetchers;
-        src = fetchFn json.fetch.args;
-      in
-      json
-      // json.fetch
-      // {
-        inherit src;
-        overrideSrc =
-          drv:
-          lib.overrideDerivation drv (orig: {
-            inherit src;
-          });
-      };
-
-    updateScript = [
-      runtimeShell
-      "-c"
-      ''
-        set -e
-        echo
-        cd ${toString ./.}
-        ${pkgs.nix-update-source}/bin/nix-update-source \
-          --prompt version \
-          --replace-attr version \
-          --set owner timbertson \
-          --set repo nix-update-source \
-          --set type fetchFromGitHub \
-          --set rev 'version-{version}' \
-          --nix-literal rev 'version-''${version}'\
-          --modify-nix default.nix
-      ''
-    ];
-  };
-
-  meta = {
-    homepage = "https://github.com/timbertson/nix-update-source";
-    description = "Utility to automate updating of nix derivation sources";
-    maintainers = with lib.maintainers; [ timbertson ];
-    license = lib.licenses.mit;
-    mainProgram = "nix-update-source";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c446bee8cce..79dd5ea3f44f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15614,8 +15614,6 @@ with pkgs;
     nix-prefetch-scripts
     ;
 
-  nix-update-source = callPackage ../tools/package-management/nix-update-source { };
-
   nix-tree = haskell.lib.compose.justStaticExecutables (haskellPackages.nix-tree);
 
   nix-serve-ng =
