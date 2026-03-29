From: "Martin Wurm" <git@mart-w.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ufbt-unwrapped: init at 0.2.6
Date: Sun, 29 Mar 2026 23:43:39 +0000
Message-ID: <504844.patch.dae51edc78c6@nixpkgs.nixlore.dev>
In-Reply-To: <504844@nixpkgs.nixlore.dev>
References: <504844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504844/commits/dae51edc78c66a48de2ef328c0aa5f2d52ce677e
X-GitHub-Login: mart-w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/ufbt-unwrapped/package.nix | 44 ++++++++++++++++++++++
 pkgs/by-name/uf/ufbt/package.nix           | 26 +++++--------
 pkgs/by-name/uf/ufbt/ufbt-unwrapped.nix    | 33 ----------------
 3 files changed, 54 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/uf/ufbt-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/uf/ufbt/ufbt-unwrapped.nix

diff --git a/pkgs/by-name/uf/ufbt-unwrapped/package.nix b/pkgs/by-name/uf/ufbt-unwrapped/package.nix
new file mode 100644
index 000000000000..dfacb5fd4a89
--- /dev/null
+++ b/pkgs/by-name/uf/ufbt-unwrapped/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "ufbt-unwrapped";
+  version = "0.2.6";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "flipperdevices";
+    repo = "flipperzero-ufbt";
+    rev = "v${version}";
+    hash = "sha256-PhuUzw/szzPakxgDf/7DYiL7reMGoFrG4CiOa2bBGd4=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools-git-versioning<2" "setuptools-git-versioning"
+  '';
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-git-versioning
+  ];
+
+  dependencies = with python3Packages; [
+    ansi
+    oslex
+  ];
+
+  meta = {
+    changelog = "https://github.com/flipperdevices/flipperzero-ufbt/releases/tag/v${version}";
+    description = "Compact tool for building and debugging applications for Flipper Zero";
+    homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
+    license = with lib.licenses; [
+      gpl3
+    ];
+    maintainers = with lib.maintainers; [ mart-w ];
+    mainProgram = "ufbt";
+  };
+}
diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
index 5e987f13d9b5..6d207ac9e0d7 100644
--- a/pkgs/by-name/uf/ufbt/package.nix
+++ b/pkgs/by-name/uf/ufbt/package.nix
@@ -1,21 +1,15 @@
 {
   lib,
-  callPackage,
   buildFHSEnv,
-  fetchFromGitHub,
-  python3Packages,
+  ufbt-unwrapped,
   libz,
 
   extraRuntimeDependencies ? [ ],
 }:
 # Wrap ufbt in an FHS wrapper as it dynamically downloads and executes toolchains
-let
-  version = "0.2.6";
-  ufbt-unwrapped = callPackage ./ufbt-unwrapped.nix { inherit version; };
-in
 buildFHSEnv {
   pname = "ufbt";
-  inherit version;
+  inherit (ufbt-unwrapped) version;
 
   targetPkgs =
     pkgs:
@@ -32,13 +26,13 @@ buildFHSEnv {
   '';
 
   meta = {
-    changelog = "https://github.com/flipperdevices/flipperzero-ufbt/releases/tag/v${version}";
-    description = "Compact tool for building and debugging applications for Flipper Zero";
-    homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
-    license = with lib.licenses; [
-      gpl3
-    ];
-    maintainers = with lib.maintainers; [ mart-w ];
-    mainProgram = "ufbt";
+    inherit (ufbt-unwrapped.meta)
+      description
+      homepage
+      changelog
+      license
+      mainProgram
+      maintainers
+      ;
   };
 }
diff --git a/pkgs/by-name/uf/ufbt/ufbt-unwrapped.nix b/pkgs/by-name/uf/ufbt/ufbt-unwrapped.nix
deleted file mode 100644
index 6e8ec98067f8..000000000000
--- a/pkgs/by-name/uf/ufbt/ufbt-unwrapped.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  version,
-  fetchFromGitHub,
-  python3Packages,
-}:
-python3Packages.buildPythonApplication {
-  pname = "ufbt-unwrapped";
-  inherit version;
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "flipperdevices";
-    repo = "flipperzero-ufbt";
-    rev = "v${version}";
-    sha256 = "sha256-PhuUzw/szzPakxgDf/7DYiL7reMGoFrG4CiOa2bBGd4=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools-git-versioning<2" "setuptools-git-versioning"
-  '';
-
-  build-system = with python3Packages; [
-    setuptools
-    setuptools-git-versioning
-  ];
-
-  dependencies = with python3Packages; [
-    ansi
-    oslex
-  ];
-}
