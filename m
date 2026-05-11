From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/43] pandoc-include: migrate to by-name
Date: Mon, 11 May 2026 22:15:36 +0000
Message-ID: <519173.patch.8a82860fd04b@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/8a82860fd04bc8b3fd91e7c1a6972f192f70b36e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoc-include/package.nix | 44 ++++++++++++++++++++
 pkgs/tools/misc/pandoc-include/default.nix | 48 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 44 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-include/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-include/default.nix

diff --git a/pkgs/by-name/pa/pandoc-include/package.nix b/pkgs/by-name/pa/pandoc-include/package.nix
new file mode 100644
index 000000000000..714bc0c20cb4
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-include/package.nix
@@ -0,0 +1,44 @@
+{
+  python3Packages,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pandoc-include";
+  version = "1.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DCsunset";
+    repo = "pandoc-include";
+    tag = "v${version}";
+    hash = "sha256-8ldIywvCExnbMNs9m7iLwM1HrTRHl7j4t3JQuBt0Z7U=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  propagatedBuildInputs = [
+    python3Packages.natsort
+    python3Packages.panflute
+    python3Packages.lxml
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
index d915a587f787..000000000000
--- a/pkgs/tools/misc/pandoc-include/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  buildPythonApplication,
-  fetchFromGitHub,
-  lib,
-  natsort,
-  panflute,
-  lxml,
-  setuptools,
-  nix-update-script,
-}:
-
-buildPythonApplication rec {
-  pname = "pandoc-include";
-  version = "1.4.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "DCsunset";
-    repo = "pandoc-include";
-    tag = "v${version}";
-    hash = "sha256-8ldIywvCExnbMNs9m7iLwM1HrTRHl7j4t3JQuBt0Z7U=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  propagatedBuildInputs = [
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
index 1e35690f2c37..7b180bd06952 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2899,8 +2899,6 @@ with pkgs;
 
   optimism = callPackage ../applications/blockchains/optimism { };
 
-  pandoc-include = python3Packages.callPackage ../tools/misc/pandoc-include { };
-
   pandoc-drawio-filter = python3Packages.callPackage ../tools/misc/pandoc-drawio-filter { };
 
   pandoc-plantuml-filter = python3Packages.callPackage ../tools/misc/pandoc-plantuml-filter { };
