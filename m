From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python3-otr: rename from otr, fix build
Date: Mon, 27 Jul 2026 00:38:49 +0000
Message-ID: <546133.patch.383949df6458@nixpkgs.nixlore.dev>
In-Reply-To: <546133@nixpkgs.nixlore.dev>
References: <546133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546133/commits/383949df645889612b98afc3c8be3d3de85cefed
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/bl/blink-qt/package.nix          |  2 +-
 .../python-modules/otr/default.nix            | 49 -------------------
 .../python-modules/python3-otr/default.nix    | 49 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 53 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/otr/default.nix
 create mode 100644 pkgs/development/python-modules/python3-otr/default.nix

diff --git a/pkgs/by-name/bl/blink-qt/package.nix b/pkgs/by-name/bl/blink-qt/package.nix
index 395bffbe4d39..a4db2740ede7 100644
--- a/pkgs/by-name/bl/blink-qt/package.nix
+++ b/pkgs/by-name/bl/blink-qt/package.nix
@@ -48,7 +48,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       lxml
       lxml-html-clean
       msrplib
-      otr
+      python3-otr
       pgpy
       pyqt6
       pyqt6-webengine
diff --git a/pkgs/development/python-modules/otr/default.nix b/pkgs/development/python-modules/otr/default.nix
deleted file mode 100644
index 38e1927c129b..000000000000
--- a/pkgs/development/python-modules/otr/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  cryptography,
-  gmpy2,
-  python3-application,
-}:
-
-buildPythonPackage rec {
-  pname = "otr";
-  version = "2.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "AGProjects";
-    repo = "python3-otr";
-    tag = version;
-    hash = "sha256-jCyPEdWDEW1x0Id//yM67SvKvYpdyIfPmcCWiRgwvb0=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    cryptography
-    gmpy2
-    python3-application
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    python3 test.py
-
-    runHook postCheck
-  '';
-
-  pythonImportsCheck = [ "otr" ];
-
-  meta = {
-    description = "Off-The-Record Messaging protocol implementation for Python";
-    homepage = "https://github.com/AGProjects/python3-otr";
-    license = lib.licenses.lgpl21Plus;
-    teams = [
-      lib.teams.ngi
-    ];
-  };
-}
diff --git a/pkgs/development/python-modules/python3-otr/default.nix b/pkgs/development/python-modules/python3-otr/default.nix
new file mode 100644
index 000000000000..1f1c56588816
--- /dev/null
+++ b/pkgs/development/python-modules/python3-otr/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cryptography,
+  gmpy2,
+  python3-application,
+}:
+
+buildPythonPackage rec {
+  pname = "python3-otr";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-otr";
+    tag = version;
+    hash = "sha256-jCyPEdWDEW1x0Id//yM67SvKvYpdyIfPmcCWiRgwvb0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cryptography
+    gmpy2
+    python3-application
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    python3 test.py
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "otr" ];
+
+  meta = {
+    description = "Off-The-Record Messaging protocol implementation for Python";
+    homepage = "https://github.com/AGProjects/python3-otr";
+    license = lib.licenses.lgpl21Plus;
+    teams = [
+      lib.teams.ngi
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1b36c48857c2..5552a6f4d9cc 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -426,6 +426,7 @@ mapAliases {
   orange-widgets-base = throw "'orange-widgets-base' has been removed as it was unmaintained and depended on qt5 webengine"; # Added 2026-02-10
   orderedset = throw "orderedset has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   orm = throw "orm has been removed as it is unmaintained"; # added 2025-08-27
+  otr = warnAlias "otr has been renamed to python3-otr" python3-otr; # Added 2026-07-26
   paho-mqtt_2 = throw "'paho-mqtt_2' has been renamed to/replaced by 'paho-mqtt'"; # Converted to throw 2025-10-29
   pam = throw "'pam' has been renamed to/replaced by 'python-pam'"; # Converted to throw 2025-10-29
   pandas-ta = throw "pandas-ta has been removed: abandoned upstream"; # added 2026-07-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 094efe2b65b0..a7b7f3572c15 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12645,8 +12645,6 @@ self: super: with self; {
 
   otpauth = callPackage ../development/python-modules/otpauth { };
 
-  otr = callPackage ../development/python-modules/otr { };
-
   ots-python = callPackage ../development/python-modules/ots-python { };
 
   otter-grader = callPackage ../development/python-modules/otter-grader { };
@@ -16892,6 +16890,8 @@ self: super: with self; {
 
   python3-openid = callPackage ../development/python-modules/python3-openid { };
 
+  python3-otr = callPackage ../development/python-modules/python3-otr { };
+
   python3-saml = callPackage ../development/python-modules/python3-saml { };
 
   python3-sipsimple = callPackage ../development/python-modules/python3-sipsimple { };
