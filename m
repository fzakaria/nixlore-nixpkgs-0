From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages: Move uefi-firmware-parser to python-modules
Date: Wed, 25 Feb 2026 01:55:07 +0000
Message-ID: <493876.patch.1dfeafd724e5@nixpkgs.nixlore.dev>
In-Reply-To: <493876@nixpkgs.nixlore.dev>
References: <493876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493876/commits/1dfeafd724e53b4481caa0fd3f7915dbe9f37acf
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uefi-firmware-parser is a Python module that is *also* an application.
Move the base Python module definition to
pkgs/development/python-modules and use toPythonApplication in the
top-level by-name.
---
 .../ue/uefi-firmware-parser/package.nix       | 44 ++++---------------
 .../uefi-firmware-parser/default.nix          | 40 +++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 50 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/development/python-modules/uefi-firmware-parser/default.nix

diff --git a/pkgs/by-name/ue/uefi-firmware-parser/package.nix b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
index f8a80b53a406..83dcd5260962 100644
--- a/pkgs/by-name/ue/uefi-firmware-parser/package.nix
+++ b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
@@ -1,38 +1,10 @@
 {
-  fetchFromGitHub,
-  lib,
-  nix-update-script,
-  python3,
+  python3Packages,
 }:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "uefi-firmware-parser";
-  version = "1.13";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "theopolis";
-    repo = "uefi-firmware-parser";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-JPNur7Ipi+Ite9B7lqDm7h7iYUga8D+l18J2knCWZpk=";
-  };
-
-  build-system = [
-    python3.pkgs.setuptools
-    python3.pkgs.wheel
-  ];
-
-  pythonRemoveDeps = [ "future" ];
-
-  pythonImportsCheck = [ "uefi_firmware" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Tool for parsing, extracting, and recreating UEFI firmware volumes";
-    homepage = "https://github.com/theopolis/uefi-firmware-parser";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    mainProgram = "uefi-firmware-parser";
-  };
-})
+let
+  inherit (python3Packages)
+    toPythonApplication
+    uefi-firmware-parser
+    ;
+in
+toPythonApplication uefi-firmware-parser
diff --git a/pkgs/development/python-modules/uefi-firmware-parser/default.nix b/pkgs/development/python-modules/uefi-firmware-parser/default.nix
new file mode 100644
index 000000000000..10458846fcbc
--- /dev/null
+++ b/pkgs/development/python-modules/uefi-firmware-parser/default.nix
@@ -0,0 +1,40 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "uefi-firmware-parser";
+  version = "1.13";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "theopolis";
+    repo = "uefi-firmware-parser";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-JPNur7Ipi+Ite9B7lqDm7h7iYUga8D+l18J2knCWZpk=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  pythonRemoveDeps = [ "future" ];
+
+  pythonImportsCheck = [ "uefi_firmware" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for parsing, extracting, and recreating UEFI firmware volumes";
+    homepage = "https://github.com/theopolis/uefi-firmware-parser";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "uefi-firmware-parser";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d9569b21b91..3138a73c4ed0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20155,6 +20155,8 @@ self: super: with self; {
     inherit (pkgs) libx11 libxext;
   };
 
+  uefi-firmware-parser = callPackage ../development/python-modules/uefi-firmware-parser { };
+
   ufal-chu-liu-edmonds = callPackage ../development/python-modules/ufal-chu-liu-edmonds { };
 
   ufmt = callPackage ../development/python-modules/ufmt { };
