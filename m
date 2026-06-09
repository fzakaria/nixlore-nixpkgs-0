From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] pandoc-include: migrate to by-name
Date: Tue, 09 Jun 2026 00:00:55 +0000
Message-ID: <529707.patch.32ea99690034@nixpkgs.nixlore.dev>
In-Reply-To: <529707@nixpkgs.nixlore.dev>
References: <529707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529707/commits/32ea996900343289453de1edf920aae1eaa90a57
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoc-include/package.nix | 44 ++++++++++++++++++++++
 pkgs/tools/misc/pandoc-include/default.nix | 44 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 44 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-include/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-include/default.nix

diff --git a/pkgs/by-name/pa/pandoc-include/package.nix b/pkgs/by-name/pa/pandoc-include/package.nix
new file mode 100644
index 000000000000..ea0931a01103
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-include/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pandoc-include";
+  version = "1.4.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DCsunset";
+    repo = "pandoc-include";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M0frQGg2nHbgY53ejMdbXKLJjXQgx8aNUVxeDDIHdp4=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  propagatedBuildInputs = with python3Packages; [
+    natsort
+    panflute
+    lxml
+  ];
+
+  pythonImportsCheck = [ "pandoc_include.main" ];
+
+  meta = {
+    description = "Pandoc filter to allow file and header includes";
+    homepage = "https://github.com/DCsunset/pandoc-include";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      ppenguin
+      DCsunset
+    ];
+    mainProgram = "pandoc-include";
+  };
+})
diff --git a/pkgs/tools/misc/pandoc-include/default.nix b/pkgs/tools/misc/pandoc-include/default.nix
deleted file mode 100644
index 99263c7495f1..000000000000
--- a/pkgs/tools/misc/pandoc-include/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "pandoc-include";
-  version = "1.4.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "DCsunset";
-    repo = "pandoc-include";
-    tag = "v${version}";
-    hash = "sha256-M0frQGg2nHbgY53ejMdbXKLJjXQgx8aNUVxeDDIHdp4=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  propagatedBuildInputs = with python3Packages; [
-    natsort
-    panflute
-    lxml
-  ];
-
-  pythonImportsCheck = [ "pandoc_include.main" ];
-
-  meta = {
-    description = "Pandoc filter to allow file and header includes";
-    homepage = "https://github.com/DCsunset/pandoc-include";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      ppenguin
-      DCsunset
-    ];
-    mainProgram = "pandoc-include";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4bae67a4ec4..35cd46b43228 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2776,8 +2776,6 @@ with pkgs;
 
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
-  pandoc-include = callPackage ../tools/misc/pandoc-include { };
-
   pandoc-drawio-filter = callPackage ../tools/misc/pandoc-drawio-filter { };
 
   pandoc-plantuml-filter = callPackage ../tools/misc/pandoc-plantuml-filter { };
