From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opendrop: migrate to by-name
Date: Sat, 19 Jul 2025 16:18:07 +0000
Message-ID: <426699.patch.24320d9a7a65@nixpkgs.nixlore.dev>
In-Reply-To: <426699@nixpkgs.nixlore.dev>
References: <426699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426699/commits/24320d9a7a65d812166f4d5fe0419b14b087cbec
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendrop/package.nix       | 63 ++++++++++++++++++++++
 pkgs/tools/networking/opendrop/default.nix | 63 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 63 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/op/opendrop/package.nix
 delete mode 100644 pkgs/tools/networking/opendrop/default.nix

diff --git a/pkgs/by-name/op/opendrop/package.nix b/pkgs/by-name/op/opendrop/package.nix
new file mode 100644
index 000000000000..04c93dd1827d
--- /dev/null
+++ b/pkgs/by-name/op/opendrop/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonApplication,
+  fetchFromGitHub,
+  fleep,
+  ifaddr,
+  libarchive-c,
+  pillow,
+  requests-toolbelt,
+  setuptools,
+  zeroconf,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+  openssl,
+}:
+
+buildPythonApplication rec {
+  pname = "opendrop";
+  version = "0.13.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "seemoo-lab";
+    repo = "opendrop";
+    rev = "v${version}";
+    hash = "sha256-4FeVQO7Z6t9mjIgesdjKx4Mi+Ro5EVGJpEFjCvB2SlA=";
+  };
+
+  nativeBuildInputs = [
+    # Tests fail if I put it on buildInputs
+    openssl
+  ];
+
+  propagatedBuildInputs = [
+    fleep
+    ifaddr
+    libarchive-c
+    pillow
+    requests-toolbelt
+    setuptools
+    zeroconf
+  ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath nativeBuildInputs}"
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  meta = with lib; {
+    description = "Open Apple AirDrop implementation written in Python";
+    homepage = "https://owlink.org/";
+    changelog = "https://github.com/seemoo-lab/opendrop/releases/tag/${src.rev}";
+    license = licenses.gpl3Only;
+    maintainers = [ ];
+    mainProgram = "opendrop";
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/tools/networking/opendrop/default.nix b/pkgs/tools/networking/opendrop/default.nix
deleted file mode 100644
index 04c93dd1827d..000000000000
--- a/pkgs/tools/networking/opendrop/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  fleep,
-  ifaddr,
-  libarchive-c,
-  pillow,
-  requests-toolbelt,
-  setuptools,
-  zeroconf,
-  pytestCheckHook,
-  writableTmpDirAsHomeHook,
-  openssl,
-}:
-
-buildPythonApplication rec {
-  pname = "opendrop";
-  version = "0.13.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "seemoo-lab";
-    repo = "opendrop";
-    rev = "v${version}";
-    hash = "sha256-4FeVQO7Z6t9mjIgesdjKx4Mi+Ro5EVGJpEFjCvB2SlA=";
-  };
-
-  nativeBuildInputs = [
-    # Tests fail if I put it on buildInputs
-    openssl
-  ];
-
-  propagatedBuildInputs = [
-    fleep
-    ifaddr
-    libarchive-c
-    pillow
-    requests-toolbelt
-    setuptools
-    zeroconf
-  ];
-
-  makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath nativeBuildInputs}"
-  ];
-
-  checkInputs = [
-    pytestCheckHook
-  ];
-
-  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
-
-  meta = with lib; {
-    description = "Open Apple AirDrop implementation written in Python";
-    homepage = "https://owlink.org/";
-    changelog = "https://github.com/seemoo-lab/opendrop/releases/tag/${src.rev}";
-    license = licenses.gpl3Only;
-    maintainers = [ ];
-    mainProgram = "opendrop";
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c7c901b772c..917f12e4f2bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -543,8 +543,6 @@ with pkgs;
 
   prefer-remote-fetch = import ../build-support/prefer-remote-fetch;
 
-  opendrop = python3Packages.callPackage ../tools/networking/opendrop { };
-
   pe-bear = libsForQt5.callPackage ../applications/misc/pe-bear { };
 
   magika = with python3Packages; toPythonApplication magika;
