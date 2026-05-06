From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] whatstyle: migrate to by-name
Date: Wed, 06 May 2026 21:42:24 +0000
Message-ID: <517448.patch.3baa9cf69d42@nixpkgs.nixlore.dev>
In-Reply-To: <517448@nixpkgs.nixlore.dev>
References: <517448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517448/commits/3baa9cf69d42931ebd62fccd5f3f88d0e0d4bbef
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatstyle/package.nix         | 43 +++++++++++++++++++
 .../tools/misc/whatstyle/default.nix          | 39 -----------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 43 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/wh/whatstyle/package.nix
 delete mode 100644 pkgs/development/tools/misc/whatstyle/default.nix

diff --git a/pkgs/by-name/wh/whatstyle/package.nix b/pkgs/by-name/wh/whatstyle/package.nix
new file mode 100644
index 000000000000..7002bcf7c055
--- /dev/null
+++ b/pkgs/by-name/wh/whatstyle/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  llvmPackages,
+}:
+
+let
+  inherit (llvmPackages) clang-unwrapped;
+in
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "whatstyle";
+  version = "0.2.0";
+  format = "setuptools";
+  src = fetchFromGitHub {
+    owner = "mikr";
+    repo = "whatstyle";
+    tag = "v${version}";
+    hash = "sha256-4LCZAEUQFPl4CBPeuqsodiAlwd8uBg+SudF5d+Vz4Gc=";
+  };
+
+  # Fix references to previous version, to avoid confusion:
+  postPatch = ''
+    substituteInPlace setup.py --replace-fail 0.1.9 ${version}
+    substituteInPlace whatstyle.py --replace-fail 0.1.9 ${version}
+  '';
+
+  nativeCheckInputs = [
+    clang-unwrapped # clang-format
+  ];
+
+  doCheck = false; # 3 or 4 failures depending on version, haven't investigated.
+
+  meta = {
+    description = "Find a code format style that fits given source files";
+    mainProgram = "whatstyle";
+    homepage = "https://github.com/mikr/whatstyle";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/tools/misc/whatstyle/default.nix b/pkgs/development/tools/misc/whatstyle/default.nix
deleted file mode 100644
index 07c78d872452..000000000000
--- a/pkgs/development/tools/misc/whatstyle/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-  clang-unwrapped,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "whatstyle";
-  version = "0.2.0";
-  format = "setuptools";
-  src = fetchFromGitHub {
-    owner = "mikr";
-    repo = "whatstyle";
-    tag = "v${version}";
-    hash = "sha256-4LCZAEUQFPl4CBPeuqsodiAlwd8uBg+SudF5d+Vz4Gc=";
-  };
-
-  # Fix references to previous version, to avoid confusion:
-  postPatch = ''
-    substituteInPlace setup.py --replace-fail 0.1.9 ${version}
-    substituteInPlace whatstyle.py --replace-fail 0.1.9 ${version}
-  '';
-
-  nativeCheckInputs = [
-    clang-unwrapped # clang-format
-  ];
-
-  doCheck = false; # 3 or 4 failures depending on version, haven't investigated.
-
-  meta = {
-    description = "Find a code format style that fits given source files";
-    mainProgram = "whatstyle";
-    homepage = "https://github.com/mikr/whatstyle";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f9e52e654f5..fa646b8b371d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5891,10 +5891,6 @@ with pkgs;
       '';
     };
 
-  whatstyle = callPackage ../development/tools/misc/whatstyle {
-    inherit (llvmPackages) clang-unwrapped;
-  };
-
   whisper-cpp-vulkan = whisper-cpp.override {
     vulkanSupport = true;
   };
