From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] yaml-cpp: move to `by-name`
Date: Tue, 16 Sep 2025 03:17:39 +0000
Message-ID: <443325.patch.b214834cb435@nixpkgs.nixlore.dev>
In-Reply-To: <443325@nixpkgs.nixlore.dev>
References: <443325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443325/commits/b214834cb4356d56964a6e822cd1b89de63731f3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaml-cpp/package.nix          | 44 +++++++++++++++++++
 .../libraries/yaml-cpp/default.nix            | 44 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/ya/yaml-cpp/package.nix
 delete mode 100644 pkgs/development/libraries/yaml-cpp/default.nix

diff --git a/pkgs/by-name/ya/yaml-cpp/package.nix b/pkgs/by-name/ya/yaml-cpp/package.nix
new file mode 100644
index 000000000000..75941866b604
--- /dev/null
+++ b/pkgs/by-name/ya/yaml-cpp/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  cmake,
+  static ? stdenv.hostPlatform.isStatic,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "yaml-cpp";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "jbeder";
+    repo = "yaml-cpp";
+    rev = version;
+    hash = "sha256-J87oS6Az1/vNdyXu3L7KmUGWzU0IAkGrGMUUha+xDXI=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    "-DYAML_CPP_BUILD_TOOLS=false"
+    (lib.cmakeBool "YAML_BUILD_SHARED_LIBS" (!static))
+    "-DINSTALL_GTEST=false"
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = with lib; {
+    description = "YAML parser and emitter for C++";
+    homepage = "https://github.com/jbeder/yaml-cpp";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ OPNA2608 ];
+  };
+}
diff --git a/pkgs/development/libraries/yaml-cpp/default.nix b/pkgs/development/libraries/yaml-cpp/default.nix
deleted file mode 100644
index 75941866b604..000000000000
--- a/pkgs/development/libraries/yaml-cpp/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gitUpdater,
-  cmake,
-  static ? stdenv.hostPlatform.isStatic,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "yaml-cpp";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "jbeder";
-    repo = "yaml-cpp";
-    rev = version;
-    hash = "sha256-J87oS6Az1/vNdyXu3L7KmUGWzU0IAkGrGMUUha+xDXI=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  cmakeFlags = [
-    "-DYAML_CPP_BUILD_TOOLS=false"
-    (lib.cmakeBool "YAML_BUILD_SHARED_LIBS" (!static))
-    "-DINSTALL_GTEST=false"
-  ];
-
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = with lib; {
-    description = "YAML parser and emitter for C++";
-    homepage = "https://github.com/jbeder/yaml-cpp";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ OPNA2608 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d427348761af..f5de26e22bf6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8325,8 +8325,6 @@ with pkgs;
 
   libwpe-fdo = callPackage ../development/libraries/libwpe/fdo.nix { };
 
-  yaml-cpp = callPackage ../development/libraries/yaml-cpp { };
-
   liquid-dsp = callPackage ../development/libraries/liquid-dsp {
     inherit (darwin) autoSignDarwinBinariesHook;
   };
