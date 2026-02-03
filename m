From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cxxtest: migrate to by-name
Date: Tue, 03 Feb 2026 21:00:48 +0000
Message-ID: <486681.patch.23043ef3a0be@nixpkgs.nixlore.dev>
In-Reply-To: <486681@nixpkgs.nixlore.dev>
References: <486681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486681/commits/23043ef3a0be40eff80050f62d2a3074425a8fbe
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cx/cxxtest/package.nix           | 51 ++++++++++++++++++
 .../development/libraries/cxxtest/default.nix | 54 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 51 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/cx/cxxtest/package.nix
 delete mode 100644 pkgs/development/libraries/cxxtest/default.nix

diff --git a/pkgs/by-name/cx/cxxtest/package.nix b/pkgs/by-name/cx/cxxtest/package.nix
new file mode 100644
index 000000000000..4e081f25b286
--- /dev/null
+++ b/pkgs/by-name/cx/cxxtest/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "cxxtest";
+  version = "4.4";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "CxxTest";
+    repo = "cxxtest";
+    rev = version;
+    sha256 = "19w92kipfhp5wvs47l0qpibn3x49sbmvkk91yxw6nwk6fafcdl17";
+  };
+
+  sourceRoot = "${src.name}/python";
+
+  nativeCheckInputs = [ python3Packages.ply ];
+
+  preCheck = ''
+    cd ../
+  '';
+
+  postCheck = ''
+    cd python3
+    python scripts/cxxtestgen --error-printer -o build/GoodSuite.cpp ../../test/GoodSuite.h
+    $CXX -I../../ -o build/GoodSuite build/GoodSuite.cpp
+    build/GoodSuite
+  '';
+
+  preInstall = ''
+    cd python3
+  '';
+
+  postInstall = ''
+    mkdir -p "$out/include"
+    cp -r ../../cxxtest "$out/include"
+  '';
+
+  meta = {
+    homepage = "https://github.com/CxxTest/cxxtest";
+    description = "Unit testing framework for C++";
+    mainProgram = "cxxtestgen";
+    license = lib.licenses.lgpl3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ juliendehos ];
+  };
+}
diff --git a/pkgs/development/libraries/cxxtest/default.nix b/pkgs/development/libraries/cxxtest/default.nix
deleted file mode 100644
index 57f809850658..000000000000
--- a/pkgs/development/libraries/cxxtest/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  ply,
-}:
-
-buildPythonApplication rec {
-  pname = "cxxtest";
-  version = "4.4";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "CxxTest";
-    repo = "cxxtest";
-    rev = version;
-    sha256 = "19w92kipfhp5wvs47l0qpibn3x49sbmvkk91yxw6nwk6fafcdl17";
-  };
-
-  sourceRoot = "${src.name}/python";
-
-  nativeCheckInputs = [ ply ];
-
-  preCheck = ''
-    cd ../
-  '';
-
-  postCheck = ''
-    cd python3
-    python scripts/cxxtestgen --error-printer -o build/GoodSuite.cpp ../../test/GoodSuite.h
-    $CXX -I../../ -o build/GoodSuite build/GoodSuite.cpp
-    build/GoodSuite
-  '';
-
-  preInstall = ''
-    cd python3
-  '';
-
-  postInstall = ''
-    mkdir -p "$out/include"
-    cp -r ../../cxxtest "$out/include"
-  '';
-
-  dontWrapPythonPrograms = true;
-
-  meta = {
-    homepage = "https://github.com/CxxTest/cxxtest";
-    description = "Unit testing framework for C++";
-    mainProgram = "cxxtestgen";
-    license = lib.licenses.lgpl3;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ juliendehos ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9c943df90e8..0915b709b1fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6366,8 +6366,6 @@ with pkgs;
     ssl_implementation = mbedtls_2;
   };
 
-  cxxtest = python3Packages.callPackage ../development/libraries/cxxtest { };
-
   # Make bdb5 the default as it is the last release under the custom
   # bsd-like license
   db = db5;
