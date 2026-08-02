From: =?utf-8?q?=E7=81=AF=E7=81=AF=E7=90=86=E7=90=86?= <76834320+Wu-XR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Rename stcgal.nix to package.nix
Date: Sun, 02 Aug 2026 09:02:35 +0000
Message-ID: <548363.patch.325d49d79ef2@nixpkgs.nixlore.dev>
In-Reply-To: <548363@nixpkgs.nixlore.dev>
References: <548363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548363/commits/325d49d79ef2bbda614b773e6c9012abafba1bf4
X-GitHub-Login: akrine346b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stcgal/package.nix | 41 ++++++++++++++++++++++++++++++
 pkgs/by-name/st/stcgal/stcgal.nix  | 41 ------------------------------
 2 files changed, 41 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/st/stcgal/package.nix
 delete mode 100644 pkgs/by-name/st/stcgal/stcgal.nix

diff --git a/pkgs/by-name/st/stcgal/package.nix b/pkgs/by-name/st/stcgal/package.nix
new file mode 100644
index 000000000000..1929010b1746
--- /dev/null
+++ b/pkgs/by-name/st/stcgal/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "stcgal";
+  version = "1.10";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "grigorig";
+    repo = "stcgal";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-SM2wtpJ1F6sfBwfX+2124fLfTtVNjwa5NqsWrhORGhI=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    pyserial
+    tqdm
+    pyusb
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "stcgal" ];
+
+  meta = {
+    description = "Command line flash programming tool for STC 8051 microcontrollers";
+    homepage = "https://github.com/grigorig/stcgal";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Wu-XR ];
+    mainProgram = "stcgal";
+  };
+})
diff --git a/pkgs/by-name/st/stcgal/stcgal.nix b/pkgs/by-name/st/stcgal/stcgal.nix
deleted file mode 100644
index 1929010b1746..000000000000
--- a/pkgs/by-name/st/stcgal/stcgal.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "stcgal";
-  version = "1.10";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "grigorig";
-    repo = "stcgal";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-SM2wtpJ1F6sfBwfX+2124fLfTtVNjwa5NqsWrhORGhI=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = with python3Packages; [
-    pyserial
-    tqdm
-    pyusb
-  ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [ "stcgal" ];
-
-  meta = {
-    description = "Command line flash programming tool for STC 8051 microcontrollers";
-    homepage = "https://github.com/grigorig/stcgal";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Wu-XR ];
-    mainProgram = "stcgal";
-  };
-})
