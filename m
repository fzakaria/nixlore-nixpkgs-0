From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] lnxlink: update to reflect PR comments
Date: Tue, 06 Oct 2026 03:41:34 +0000
Message-ID: <570735.patch.c5ae1bdb37ec@nixpkgs.nixlore.dev>
In-Reply-To: <570735@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735/commits/c5ae1bdb37ec88db65c756b4d088da9cd35dd202
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbus-idle/default.nix        | 11 ++++++-----
 .../python-modules/dbus-mediaplayer/default.nix | 11 ++++++-----
 .../dbus-networkdevices/default.nix             | 11 ++++++-----
 .../dbus-notification/default.nix               | 17 ++++++++++-------
 .../python-modules/nvsmi/default.nix            | 10 ++++++----
 .../python-modules/pyamdgpuinfo/default.nix     | 16 +++++++++-------
 .../python-modules/xlib-hotkeys/default.nix     | 15 +++++++++------
 7 files changed, 52 insertions(+), 39 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-idle/default.nix b/pkgs/development/python-modules/dbus-idle/default.nix
index 63649a48fd99..6018e78500ac 100644
--- a/pkgs/development/python-modules/dbus-idle/default.nix
+++ b/pkgs/development/python-modules/dbus-idle/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   setuptools,
@@ -16,10 +16,11 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchPypi {
-    pname = "dbus_idle";
-    inherit (finalAttrs) version;
-    hash = "sha256-r7vIeB08DgcqsR3DQv+6ggJnxn9XGKCc52moVOhYbH0=";
+  src = fetchFromGitHub {
+    owner = "bkbilly";
+    repo = "dbus_idle";
+    tag = finalAttrs.version;
+    hash = "sha256-0ONEXtITw8DKjngPYvC0kMCK8CVHSOAU85wPMsFPQRs=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/dbus-mediaplayer/default.nix b/pkgs/development/python-modules/dbus-mediaplayer/default.nix
index 934526739a75..a1b9a5be074c 100644
--- a/pkgs/development/python-modules/dbus-mediaplayer/default.nix
+++ b/pkgs/development/python-modules/dbus-mediaplayer/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   setuptools,
@@ -16,10 +16,11 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchPypi {
-    pname = "dbus_mediaplayer";
-    inherit (finalAttrs) version;
-    hash = "sha256-LKr/DdnceXfmS7V03HoiOEWshRdFJltoDetYap31ZOU=";
+  src = fetchFromGitHub {
+    owner = "bkbilly";
+    repo = "dbus_mediaplayer";
+    tag = finalAttrs.version;
+    hash = "sha256-9T6eiszbBjKwxDS+s3SiCz413a6gS7t6oZzetUyRKxA=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/dbus-networkdevices/default.nix b/pkgs/development/python-modules/dbus-networkdevices/default.nix
index 5129d24e3a0c..9d624a6e783d 100644
--- a/pkgs/development/python-modules/dbus-networkdevices/default.nix
+++ b/pkgs/development/python-modules/dbus-networkdevices/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   setuptools,
@@ -16,10 +16,11 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchPypi {
-    pname = "dbus_networkdevices";
-    inherit (finalAttrs) version;
-    hash = "sha256-SrKC+KZsgrOQ18WO8PfTk6GObObM2KJNN6ppJr32EIU=";
+  src = fetchFromGitHub {
+    owner = "bkbilly";
+    repo = "dbus_networkdevices";
+    tag = finalAttrs.version;
+    hash = "sha256-NSV5RowDHd7EtTajmYs8VpBjI38hD8Fwhfpr1QQ2fbg=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/dbus-notification/default.nix b/pkgs/development/python-modules/dbus-notification/default.nix
index 33dfca1d4bbb..3496cb136d37 100644
--- a/pkgs/development/python-modules/dbus-notification/default.nix
+++ b/pkgs/development/python-modules/dbus-notification/default.nix
@@ -1,13 +1,16 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   setuptools,
 
   # dependencies
   jeepney,
+
+  # tests
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -16,18 +19,18 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchPypi {
-    pname = "dbus_notification";
-    inherit (finalAttrs) version;
-    hash = "sha256-W/503FQPlOdV7gXOCn8obpSGhXmrIeGzScZfeKNk30g=";
+  src = fetchFromGitHub {
+    owner = "bkbilly";
+    repo = "dbus_notification";
+    tag = finalAttrs.version;
+    hash = "sha256-/lEaaWSqWtWZ1cJKkYQkMBUAw9VaUM+wNzjNHeQGNqU=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ jeepney ];
 
-  # Upstream ships no test suite.
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "dbus_notification" ];
 
diff --git a/pkgs/development/python-modules/nvsmi/default.nix b/pkgs/development/python-modules/nvsmi/default.nix
index d56696d54f7c..f8aceafd0988 100644
--- a/pkgs/development/python-modules/nvsmi/default.nix
+++ b/pkgs/development/python-modules/nvsmi/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   poetry-core,
@@ -13,9 +13,11 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-waORx8Ta3G7FcpCf8DckUdRk663BROWqX7vMiT3Le/o=";
+  src = fetchFromGitHub {
+    owner = "pmav99";
+    repo = "nvsmi";
+    tag = finalAttrs.version;
+    hash = "sha256-oyvkxW9dNxc3Izko88BcVSDQJcpafN6qoxuPt69n5Cg=";
   };
 
   # Packaged before poetry split its build backend out into poetry-core, so the declared backend no
diff --git a/pkgs/development/python-modules/pyamdgpuinfo/default.nix b/pkgs/development/python-modules/pyamdgpuinfo/default.nix
index de04f28a9ede..e86369bc0f72 100644
--- a/pkgs/development/python-modules/pyamdgpuinfo/default.nix
+++ b/pkgs/development/python-modules/pyamdgpuinfo/default.nix
@@ -1,12 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   cython,
   setuptools,
-  wheel,
 
   # buildInputs
   libdrm,
@@ -18,22 +17,25 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-44mYHwC/Qv3kEjOViiHGKIhTpGx9/nsGKyq+BUz7HXs=";
+  src = fetchFromGitHub {
+    owner = "mark9064";
+    repo = "pyamdgpuinfo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-K4PcIgYn9lC6iHNjL9AQ1dUQEBueWbAF98BPC/xiBgE=";
   };
 
   # The Cython extension is compiled against libdrm's amdgpu headers, which upstream looks for at the
   # Debian/Arch location.
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail 'include_dirs=["/usr/include/libdrm"]' 'include_dirs=["${libdrm.dev}/include/libdrm"]'
+      --replace-fail \
+        'include_dirs=["/usr/include/libdrm"]' \
+        'include_dirs=["${libdrm.dev}/include/libdrm"]'
   '';
 
   build-system = [
     cython
     setuptools
-    wheel
   ];
 
   buildInputs = [ libdrm ];
diff --git a/pkgs/development/python-modules/xlib-hotkeys/default.nix b/pkgs/development/python-modules/xlib-hotkeys/default.nix
index 306961b110e8..6cd9b6f593af 100644
--- a/pkgs/development/python-modules/xlib-hotkeys/default.nix
+++ b/pkgs/development/python-modules/xlib-hotkeys/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   setuptools,
@@ -16,17 +16,20 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchPypi {
-    pname = "xlib_hotkeys";
-    inherit (finalAttrs) version;
-    hash = "sha256-KRGoZ45OgU5UOMZImTDIrgTXFPzaAN0N/IvHeonW2UU=";
+  src = fetchFromGitHub {
+    owner = "bkbilly";
+    repo = "xlib_hotkeys";
+    tag = finalAttrs.version;
+    hash = "sha256-9NqvxhRvmqLwUL6Y6i9oRY7+VaRefytGqiBzaEG/r4g=";
   };
 
   # Upstream pins its build backend with `~=` to versions from 2023. Nothing in the build actually
   # needs them, and nixpkgs checks build dependencies, so relax them to what is available.
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'requires = ["setuptools~=68.0.0", "wheel~=0.40.0"]' 'requires = ["setuptools"]'
+      --replace-fail \
+        'requires = ["setuptools~=68.0.0", "wheel~=0.40.0"]' \
+        'requires = ["setuptools"]'
   '';
 
   build-system = [ setuptools ];
