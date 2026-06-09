From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] pandoc-fignos: migrate to by-name
Date: Tue, 09 Jun 2026 00:00:59 +0000
Message-ID: <529707.patch.d936e4be545f@nixpkgs.nixlore.dev>
In-Reply-To: <529707@nixpkgs.nixlore.dev>
References: <529707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529707/commits/d936e4be545fe47268d5c8c83df77414e03b60cd
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoc-fignos/package.nix | 35 +++++++++++++++++++++++
 pkgs/tools/misc/pandoc-fignos/default.nix | 35 -----------------------
 pkgs/top-level/all-packages.nix           |  1 -
 3 files changed, 35 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-fignos/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-fignos/default.nix

diff --git a/pkgs/by-name/pa/pandoc-fignos/package.nix b/pkgs/by-name/pa/pandoc-fignos/package.nix
new file mode 100644
index 000000000000..4e392a53570a
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-fignos/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pandoc-fignos";
+  version = "2.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tomduck";
+    repo = finalAttrs.pname;
+    rev = finalAttrs.version;
+    hash = "sha256-eDwAW0nLB4YqrWT3Ajt9bmX1A43wl+tOPm2St5VpCLk=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    setuptools
+  ];
+
+  propagatedBuildInputs = with python3Packages; [ pandoc-xnos ];
+
+  # Different pandoc executables are not available
+  doCheck = false;
+
+  meta = {
+    description = "Standalone pandoc filter from the pandoc-xnos suite for numbering figures and figure references";
+    homepage = "https://github.com/tomduck/pandoc-fignos";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ppenguin ];
+    mainProgram = "pandoc-fignos";
+  };
+})
diff --git a/pkgs/tools/misc/pandoc-fignos/default.nix b/pkgs/tools/misc/pandoc-fignos/default.nix
deleted file mode 100644
index eb257c306ae4..000000000000
--- a/pkgs/tools/misc/pandoc-fignos/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "pandoc-fignos";
-  version = "2.4.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tomduck";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-eDwAW0nLB4YqrWT3Ajt9bmX1A43wl+tOPm2St5VpCLk=";
-  };
-
-  nativeBuildInputs = with python3Packages; [
-    setuptools
-  ];
-
-  propagatedBuildInputs = with python3Packages; [ pandoc-xnos ];
-
-  # Different pandoc executables are not available
-  doCheck = false;
-
-  meta = {
-    description = "Standalone pandoc filter from the pandoc-xnos suite for numbering figures and figure references";
-    homepage = "https://github.com/tomduck/pandoc-fignos";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ppenguin ];
-    mainProgram = "pandoc-fignos";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 383808706f57..9e86fb0b4c16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2776,7 +2776,6 @@ with pkgs;
 
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
-  pandoc-fignos = callPackage ../tools/misc/pandoc-fignos { };
   pandoc-secnos = callPackage ../tools/misc/pandoc-secnos { };
   pandoc-tablenos = callPackage ../tools/misc/pandoc-tablenos { };
 
