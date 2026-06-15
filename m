From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/38] online-judge-template-g-generator: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:55 +0000
Message-ID: <532002.patch.90c939faae38@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/90c939faae3822fe94d769550ff89adb3adf67a7
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0747e884ad75a7b42801eb4c8d486083d2bc2ab7)
---
 .../package.nix                               | 42 +++++++++++++++++++
 .../default.nix                               | 42 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 42 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/on/online-judge-template-generator/package.nix
 delete mode 100644 pkgs/tools/misc/online-judge-template-generator/default.nix

diff --git a/pkgs/by-name/on/online-judge-template-generator/package.nix b/pkgs/by-name/on/online-judge-template-generator/package.nix
new file mode 100644
index 000000000000..1f4592222a88
--- /dev/null
+++ b/pkgs/by-name/on/online-judge-template-generator/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "online-judge-template-generator";
+  version = "4.8.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "online-judge-tools";
+    repo = "template-generator";
+    rev = "v${version}";
+    sha256 = "sha256-cS1ED1a92fEFqy6ht8UFjxocWIm35IA/VuaPSLsdlqg=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    appdirs
+    beautifulsoup4
+    colorlog
+    mako
+    online-judge-api-client
+    online-judge-tools
+    ply
+    pyyaml
+    requests
+    setuptools
+    toml
+  ];
+
+  # Needs internet to run tests
+  doCheck = false;
+
+  meta = {
+    description = "Analyze problems of competitive programming and automatically generate boilerplate";
+    homepage = "https://github.com/online-judge-tools/template-generator";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sei40kr ];
+  };
+}
diff --git a/pkgs/tools/misc/online-judge-template-generator/default.nix b/pkgs/tools/misc/online-judge-template-generator/default.nix
deleted file mode 100644
index 1f4592222a88..000000000000
--- a/pkgs/tools/misc/online-judge-template-generator/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "online-judge-template-generator";
-  version = "4.8.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "online-judge-tools";
-    repo = "template-generator";
-    rev = "v${version}";
-    sha256 = "sha256-cS1ED1a92fEFqy6ht8UFjxocWIm35IA/VuaPSLsdlqg=";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    appdirs
-    beautifulsoup4
-    colorlog
-    mako
-    online-judge-api-client
-    online-judge-tools
-    ply
-    pyyaml
-    requests
-    setuptools
-    toml
-  ];
-
-  # Needs internet to run tests
-  doCheck = false;
-
-  meta = {
-    description = "Analyze problems of competitive programming and automatically generate boilerplate";
-    homepage = "https://github.com/online-judge-tools/template-generator";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sei40kr ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 59c3eba66dd1..187d051be023 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1812,8 +1812,6 @@ with pkgs;
 
   ocrmypdf = with python3.pkgs; toPythonApplication ocrmypdf;
 
-  online-judge-template-generator = callPackage ../tools/misc/online-judge-template-generator { };
-
   online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
 
   inherit (ocamlPackages) patdiff;
