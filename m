From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/38] enochecker-test: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:50 +0000
Message-ID: <532002.patch.1081087c1275@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/1081087c1275a624b7907b068b6ca16258c45e15
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 999b01b89e6755a5475de8f325b7e5dd3bc1d332)
---
 pkgs/by-name/en/enochecker-test/package.nix   | 51 +++++++++++++++++++
 .../tools/enochecker-test/default.nix         | 51 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 51 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/en/enochecker-test/package.nix
 delete mode 100644 pkgs/development/tools/enochecker-test/default.nix

diff --git a/pkgs/by-name/en/enochecker-test/package.nix b/pkgs/by-name/en/enochecker-test/package.nix
new file mode 100644
index 000000000000..bda92eaf7153
--- /dev/null
+++ b/pkgs/by-name/en/enochecker-test/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "enochecker-test";
+  version = "0.9.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "enochecker_test";
+    hash = "sha256-M0RTstFePU7O51YVEncVDuuR6F7R8mfdKbO0j7k/o8Q=";
+  };
+
+  nativeBuildInputs = [
+  ];
+
+  pythonRelaxDeps = true;
+
+  propagatedBuildInputs = with python3Packages; [
+    certifi
+    charset-normalizer
+    enochecker-core
+    exceptiongroup
+    idna
+    iniconfig
+    jsons
+    packaging
+    pluggy
+    pytest
+    requests
+    tomli
+    typish
+    urllib3
+  ];
+
+  # tests require network access
+  doCheck = false;
+
+  meta = {
+    description = "Automatically test services/checker using the enochecker API";
+    mainProgram = "enochecker_test";
+    homepage = "https://github.com/enowars/enochecker_test";
+    changelog = "https://github.com/enowars/enochecker_test/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fwc ];
+  };
+}
diff --git a/pkgs/development/tools/enochecker-test/default.nix b/pkgs/development/tools/enochecker-test/default.nix
deleted file mode 100644
index bda92eaf7153..000000000000
--- a/pkgs/development/tools/enochecker-test/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "enochecker-test";
-  version = "0.9.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit version;
-    pname = "enochecker_test";
-    hash = "sha256-M0RTstFePU7O51YVEncVDuuR6F7R8mfdKbO0j7k/o8Q=";
-  };
-
-  nativeBuildInputs = [
-  ];
-
-  pythonRelaxDeps = true;
-
-  propagatedBuildInputs = with python3Packages; [
-    certifi
-    charset-normalizer
-    enochecker-core
-    exceptiongroup
-    idna
-    iniconfig
-    jsons
-    packaging
-    pluggy
-    pytest
-    requests
-    tomli
-    typish
-    urllib3
-  ];
-
-  # tests require network access
-  doCheck = false;
-
-  meta = {
-    description = "Automatically test services/checker using the enochecker API";
-    mainProgram = "enochecker_test";
-    homepage = "https://github.com/enowars/enochecker_test";
-    changelog = "https://github.com/enowars/enochecker_test/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fwc ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d88abc9ab02..95984ad974be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -401,8 +401,6 @@ with pkgs;
 
   dnf4 = python3Packages.callPackage ../development/python-modules/dnf4/wrapper.nix { };
 
-  enochecker-test = callPackage ../development/tools/enochecker-test { };
-
   inherit (gridlock) nyarr;
 
   lshw-gui = lshw.override { withGUI = true; };
