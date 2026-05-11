From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/43] cambrinary: migrate to by-name
Date: Mon, 11 May 2026 22:16:08 +0000
Message-ID: <519173.patch.b982333dc8a8@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/b982333dc8a8cb549fa9012debbca4d91f8d95ae
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cambrinary/default.nix | 41 -------------------
 pkgs/by-name/ca/cambrinary/package.nix        | 38 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 38 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/misc/cambrinary/default.nix
 create mode 100644 pkgs/by-name/ca/cambrinary/package.nix

diff --git a/pkgs/applications/misc/cambrinary/default.nix b/pkgs/applications/misc/cambrinary/default.nix
deleted file mode 100644
index d6cc80437598..000000000000
--- a/pkgs/applications/misc/cambrinary/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  flit,
-  aiohttp,
-  beautifulsoup4,
-}:
-
-buildPythonApplication {
-  pname = "cambrinary";
-  version = "unstable-2023-07-16";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "xueyuanl";
-    repo = "cambrinary";
-    rev = "f0792ef70654a48a7677b6e1a7dee454b2c0971c";
-    hash = "sha256-wDcvpKAY/6lBjO5h3qKH3+Y2G2gm7spcKCXFMt/bAtE=";
-  };
-
-  nativeBuildInputs = [
-    flit
-  ];
-
-  propagatedBuildInputs = [
-    aiohttp
-    beautifulsoup4
-  ];
-
-  pythonImportsCheck = [ "cambrinary" ];
-
-  meta = {
-    description = "Cambridge dictionary in a terminal";
-    mainProgram = "cambrinary";
-    homepage = "https://github.com/xueyuanl/cambrinary";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/ca/cambrinary/package.nix b/pkgs/by-name/ca/cambrinary/package.nix
new file mode 100644
index 000000000000..af956766b88c
--- /dev/null
+++ b/pkgs/by-name/ca/cambrinary/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "cambrinary";
+  version = "unstable-2023-07-16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "xueyuanl";
+    repo = "cambrinary";
+    rev = "f0792ef70654a48a7677b6e1a7dee454b2c0971c";
+    hash = "sha256-wDcvpKAY/6lBjO5h3qKH3+Y2G2gm7spcKCXFMt/bAtE=";
+  };
+
+  nativeBuildInputs = [
+    python3Packages.flit
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.aiohttp
+    python3Packages.beautifulsoup4
+  ];
+
+  pythonImportsCheck = [ "cambrinary" ];
+
+  meta = {
+    description = "Cambridge dictionary in a terminal";
+    mainProgram = "cambrinary";
+    homepage = "https://github.com/xueyuanl/cambrinary";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d9235a60dd7..8801ade08f68 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1648,8 +1648,6 @@ with pkgs;
 
   intelLlvmStdenv = intel-llvm.stdenv;
 
-  cambrinary = python3Packages.callPackage ../applications/misc/cambrinary { };
-
   cplex = callPackage ../applications/science/math/cplex (config.cplex or { });
 
   cot = with python3Packages; toPythonApplication cot;
