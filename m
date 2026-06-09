From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] psrecord: move to pkgs/by-name
Date: Tue, 09 Jun 2026 00:30:07 +0000
Message-ID: <529715.patch.fa2f2151368c@nixpkgs.nixlore.dev>
In-Reply-To: <529715@nixpkgs.nixlore.dev>
References: <529715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529715/commits/fa2f2151368c7882bac41c3cdac99ad5ef868357
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.6
---
 pkgs/by-name/ps/psrecord/package.nix | 43 ++++++++++++++++++++++++++++
 pkgs/tools/misc/psrecord/default.nix | 41 --------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 43 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/ps/psrecord/package.nix
 delete mode 100644 pkgs/tools/misc/psrecord/default.nix

diff --git a/pkgs/by-name/ps/psrecord/package.nix b/pkgs/by-name/ps/psrecord/package.nix
new file mode 100644
index 000000000000..ed33f2b67153
--- /dev/null
+++ b/pkgs/by-name/ps/psrecord/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "psrecord";
+  version = "1.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    sha256 = "sha256-WXcYVIi1ZwI5xziVGcqEy5BN3fEQH/825EWJjYcUVLE=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    psutil
+    matplotlib
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytest
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    pytest psrecord
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Record the CPU and memory activity of a process";
+    homepage = "https://github.com/astrofrog/psrecord";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ johnazoidberg ];
+    mainProgram = "psrecord";
+  };
+})
diff --git a/pkgs/tools/misc/psrecord/default.nix b/pkgs/tools/misc/psrecord/default.nix
deleted file mode 100644
index 53a14136e88d..000000000000
--- a/pkgs/tools/misc/psrecord/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  psutil,
-  matplotlib,
-  pytest,
-}:
-buildPythonApplication rec {
-  pname = "psrecord";
-  version = "1.4";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-WXcYVIi1ZwI5xziVGcqEy5BN3fEQH/825EWJjYcUVLE=";
-  };
-
-  propagatedBuildInputs = [
-    psutil
-    matplotlib
-  ];
-
-  nativeCheckInputs = [
-    pytest
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-    pytest psrecord
-    runHook postCheck
-  '';
-
-  meta = {
-    description = "Record the CPU and memory activity of a process";
-    homepage = "https://github.com/astrofrog/psrecord";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ johnazoidberg ];
-    mainProgram = "psrecord";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bfbf974ece2d..838e6fcf07ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1836,8 +1836,6 @@ with pkgs;
 
   pixcat = with python3Packages; toPythonApplication pixcat;
 
-  psrecord = python3Packages.callPackage ../tools/misc/psrecord { };
-
   remarkable-mouse = python3Packages.callPackage ../applications/misc/remarkable/remarkable-mouse { };
 
   ropgadget = with python3Packages; toPythonApplication ropgadget;
