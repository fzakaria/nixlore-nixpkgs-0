From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/38] pandoc-include: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:58 +0000
Message-ID: <532002.patch.303d95e423c8@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/303d95e423c8ab6029efab38a3f98f390ad26423
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 161d0eecaaf35311cab442efb92a7e7979a4f23c)
---
 pkgs/by-name/pa/pandoc-include/package.nix | 44 ++++++++++++++++++++++
 pkgs/tools/misc/pandoc-include/default.nix | 44 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 44 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-include/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-include/default.nix

diff --git a/pkgs/by-name/pa/pandoc-include/package.nix b/pkgs/by-name/pa/pandoc-include/package.nix
new file mode 100644
index 000000000000..99263c7495f1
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
+python3Packages.buildPythonApplication rec {
+  pname = "pandoc-include";
+  version = "1.4.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DCsunset";
+    repo = "pandoc-include";
+    tag = "v${version}";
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
+}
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
index f543da1d7852..5042b7c67b10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2803,8 +2803,6 @@ with pkgs;
 
   optimism = callPackage ../applications/blockchains/optimism { };
 
-  pandoc-include = callPackage ../tools/misc/pandoc-include { };
-
   pandoc-drawio-filter = callPackage ../tools/misc/pandoc-drawio-filter { };
 
   pandoc-plantuml-filter = callPackage ../tools/misc/pandoc-plantuml-filter { };
