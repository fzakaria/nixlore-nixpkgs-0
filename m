From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dazel: migrate to by-name
Date: Wed, 11 Feb 2026 21:27:16 +0000
Message-ID: <489544.patch.5283690260c8@nixpkgs.nixlore.dev>
In-Reply-To: <489544@nixpkgs.nixlore.dev>
References: <489544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489544/commits/5283690260c8ebd3b41829bdca6b7052818de18d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dazel/package.nix        | 28 ++++++++++++++++++++++++
 pkgs/development/tools/dazel/default.nix | 27 -----------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 28 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/da/dazel/package.nix
 delete mode 100644 pkgs/development/tools/dazel/default.nix

diff --git a/pkgs/by-name/da/dazel/package.nix b/pkgs/by-name/da/dazel/package.nix
new file mode 100644
index 000000000000..8e44957875ff
--- /dev/null
+++ b/pkgs/by-name/da/dazel/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "dazel";
+  version = "0.0.43";
+  pyproject = true;
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-2enQRKg4CAPGHte02io+EfiW9AmuP3Qi41vNQeChg+8=";
+  };
+
+  meta = {
+    homepage = "https://github.com/nadirizr/dazel";
+    description = "Run Google's bazel inside a docker container via a seamless proxy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      malt3
+    ];
+  };
+}
diff --git a/pkgs/development/tools/dazel/default.nix b/pkgs/development/tools/dazel/default.nix
deleted file mode 100644
index cfc669c4feb8..000000000000
--- a/pkgs/development/tools/dazel/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  setuptools,
-}:
-buildPythonApplication rec {
-  pname = "dazel";
-  version = "0.0.43";
-  pyproject = true;
-
-  build-system = [ setuptools ];
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-2enQRKg4CAPGHte02io+EfiW9AmuP3Qi41vNQeChg+8=";
-  };
-
-  meta = {
-    homepage = "https://github.com/nadirizr/dazel";
-    description = "Run Google's bazel inside a docker container via a seamless proxy";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      malt3
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb7b195c2e66..8f9af2036a1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1468,8 +1468,6 @@ with pkgs;
 
   inherit (cue) writeCueValidator;
 
-  dazel = python3Packages.callPackage ../development/tools/dazel { };
-
   detect-secrets = with python3Packages; toPythonApplication detect-secrets;
 
   deterministic-host-uname = deterministic-uname.override {
