From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/43] online-judge-template-generator: migrate to by-name
Date: Mon, 11 May 2026 22:15:28 +0000
Message-ID: <519173.patch.8842d34554ac@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/8842d34554ac7131e1da7868dc47a2e4e99d5882
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 42 +++++++++++++++
 .../default.nix                               | 53 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 42 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/on/online-judge-template-generator/package.nix
 delete mode 100644 pkgs/tools/misc/online-judge-template-generator/default.nix

diff --git a/pkgs/by-name/on/online-judge-template-generator/package.nix b/pkgs/by-name/on/online-judge-template-generator/package.nix
new file mode 100644
index 000000000000..c7089e54dddc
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
+  propagatedBuildInputs = [
+    python3Packages.appdirs
+    python3Packages.beautifulsoup4
+    python3Packages.colorlog
+    python3Packages.mako
+    python3Packages.online-judge-api-client
+    python3Packages.online-judge-tools
+    python3Packages.ply
+    python3Packages.pyyaml
+    python3Packages.requests
+    python3Packages.setuptools
+    python3Packages.toml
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
index 1335fcc6a52e..000000000000
--- a/pkgs/tools/misc/online-judge-template-generator/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  appdirs,
-  beautifulsoup4,
-  colorlog,
-  fetchFromGitHub,
-  mako,
-  online-judge-api-client,
-  online-judge-tools,
-  ply,
-  pyyaml,
-  requests,
-  setuptools,
-  toml,
-}:
-
-buildPythonApplication rec {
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
-  propagatedBuildInputs = [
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
index d1b5b9cec82a..97416602df23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1862,10 +1862,6 @@ with pkgs;
 
   ocrmypdf = with python3.pkgs; toPythonApplication ocrmypdf;
 
-  online-judge-template-generator =
-    python3Packages.callPackage ../tools/misc/online-judge-template-generator
-      { };
-
   online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
 
   inherit (ocamlPackages) patdiff;
