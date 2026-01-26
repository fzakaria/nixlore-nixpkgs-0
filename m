From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] pyznap: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:20 +0000
Message-ID: <483842.patch.2a7711e8a5bd@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/2a7711e8a5bd9aad1475fbbf5660be85953e0387
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/py/pyznap/package.nix   | 31 +++++++++++++++++++++++++++
 pkgs/tools/backup/pyznap/default.nix | 32 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 31 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/py/pyznap/package.nix
 delete mode 100644 pkgs/tools/backup/pyznap/default.nix

diff --git a/pkgs/by-name/py/pyznap/package.nix b/pkgs/by-name/py/pyznap/package.nix
new file mode 100644
index 000000000000..54aa459d6b3b
--- /dev/null
+++ b/pkgs/by-name/py/pyznap/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pyznap";
+  version = "1.6.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "88bf1d6de2c11f14acbdfa01b61eb95c94f95d829ddebdaee3786b64ccb93ae3";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    setuptools
+  ];
+
+  # tests aren't included in the PyPI packages
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/yboetz/pyznap";
+    description = "ZFS snapshot tool written in python";
+    mainProgram = "pyznap";
+    license = with lib.licenses; [ gpl3 ];
+    maintainers = with lib.maintainers; [ rbrewer ];
+  };
+}
diff --git a/pkgs/tools/backup/pyznap/default.nix b/pkgs/tools/backup/pyznap/default.nix
deleted file mode 100644
index 082ffe7df651..000000000000
--- a/pkgs/tools/backup/pyznap/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  setuptools,
-}:
-
-buildPythonApplication rec {
-  pname = "pyznap";
-  version = "1.6.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "88bf1d6de2c11f14acbdfa01b61eb95c94f95d829ddebdaee3786b64ccb93ae3";
-  };
-
-  propagatedBuildInputs = [
-    setuptools
-  ];
-
-  # tests aren't included in the PyPI packages
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/yboetz/pyznap";
-    description = "ZFS snapshot tool written in python";
-    mainProgram = "pyznap";
-    license = with lib.licenses; [ gpl3 ];
-    maintainers = with lib.maintainers; [ rbrewer ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 914025512de8..622920e422e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1943,8 +1943,6 @@ with pkgs;
 
   pixcat = with python3Packages; toPythonApplication pixcat;
 
-  pyznap = python3Packages.callPackage ../tools/backup/pyznap { };
-
   psrecord = python3Packages.callPackage ../tools/misc/psrecord { };
 
   remarkable-mouse = python3Packages.callPackage ../applications/misc/remarkable/remarkable-mouse { };
