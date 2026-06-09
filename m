From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] apc-temp-fetch: migrate to by-name
Date: Tue, 09 Jun 2026 01:25:05 +0000
Message-ID: <529731.patch.2d839f48efe0@nixpkgs.nixlore.dev>
In-Reply-To: <529731@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731/commits/2d839f48efe00f8a42b2b99a42e4c1378caa238a
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apc-temp-fetch/package.nix    | 36 ++++++++++++++++++
 .../networking/apc-temp-fetch/default.nix     | 38 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 36 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/ap/apc-temp-fetch/package.nix
 delete mode 100644 pkgs/tools/networking/apc-temp-fetch/default.nix

diff --git a/pkgs/by-name/ap/apc-temp-fetch/package.nix b/pkgs/by-name/ap/apc-temp-fetch/package.nix
new file mode 100644
index 000000000000..a1b4d2a48e5d
--- /dev/null
+++ b/pkgs/by-name/ap/apc-temp-fetch/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "apc-temp-fetch";
+  version = "0.0.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "APC-Temp-fetch";
+    inherit (finalAttrs) version;
+    hash = "sha256-lXGj/xrOkdMMYvuyVVSCojjQlzISFUT14VTn//iOARo=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "APC_Temp_fetch"
+  ];
+
+  meta = {
+    description = "Unified temperature fetcher interface to several UPS network adapters";
+    homepage = "https://github.com/YZITE/APC_Temp_fetch";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/tools/networking/apc-temp-fetch/default.nix b/pkgs/tools/networking/apc-temp-fetch/default.nix
deleted file mode 100644
index 887421233df2..000000000000
--- a/pkgs/tools/networking/apc-temp-fetch/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  requests,
-  setuptools,
-}:
-
-buildPythonApplication rec {
-  pname = "apc-temp-fetch";
-  version = "0.0.2";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "APC-Temp-fetch";
-    inherit version;
-    hash = "sha256-lXGj/xrOkdMMYvuyVVSCojjQlzISFUT14VTn//iOARo=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    requests
-  ];
-
-  pythonImportsCheck = [
-    "APC_Temp_fetch"
-  ];
-
-  meta = {
-    description = "Unified temperature fetcher interface to several UPS network adapters";
-    homepage = "https://github.com/YZITE/APC_Temp_fetch";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56834e3bd07d..6c0c1ace4016 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1810,8 +1810,6 @@ with pkgs;
     util-linux = util-linuxMinimal;
   };
 
-  apc-temp-fetch = with python3.pkgs; callPackage ../tools/networking/apc-temp-fetch { };
-
   asciidoc-full = asciidoc.override {
     enableStandardFeatures = true;
   };
