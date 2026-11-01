From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libparse-python: rename to lln-libparse
Date: Sun, 01 Nov 2026 09:22:32 +0000
Message-ID: <581689.patch.63a2b5f5755e@nixpkgs.nixlore.dev>
In-Reply-To: <581689@nixpkgs.nixlore.dev>
References: <581689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581689/commits/63a2b5f5755ea82487abce2aef4fec78aa2db165
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's actual distribution name is "lln-libparse", not
"libparse-python". Match it instead of working around the mismatch
with dontCheckPythonMetadata.

Addresses review feedback on #551828:
https://github.com/NixOS/nixpkgs/pull/551828#pullrequestreview-5725566477

Assisted-by: Claude Code (Claude Sonnet 5, claude-sonnet-5)
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/li/librelane/package.nix         |  2 +-
 .../libparse-python/package.nix               | 54 -------------------
 .../python-modules/lln-libparse/package.nix   | 51 ++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 55 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/development/python-modules/libparse-python/package.nix
 create mode 100644 pkgs/development/python-modules/lln-libparse/package.nix

diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
index 59e31e53706c..d939c3407676 100644
--- a/pkgs/by-name/li/librelane/package.nix
+++ b/pkgs/by-name/li/librelane/package.nix
@@ -54,7 +54,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     cloup
     deprecated
     httpx
-    libparse-python
+    lln-libparse
     lxml
     numpy
     pandas
diff --git a/pkgs/development/python-modules/libparse-python/package.nix b/pkgs/development/python-modules/libparse-python/package.nix
deleted file mode 100644
index b4265849ac98..000000000000
--- a/pkgs/development/python-modules/libparse-python/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  setuptools,
-  pybind11,
-  unstableGitUpdater,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "libparse-python";
-  version = "0-unstable-2025-08-30";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "librelane";
-    repo = "libparse-python";
-    rev = "ff5b26da3d66affb60696fd6c4af7f8726729c8c";
-    fetchSubmodules = true;
-    hash = "sha256-H2UHh5RbxJ65yTbLybCEanl5qA4o0e/0rAQKmIhvXeQ=";
-  };
-
-  postPatch = ''
-    substituteInPlace yosys/passes/techmap/libparse.cc \
-        --replace-fail \
-          "void LibertyParser::error" \
-          "__attribute__((weak)) void LibertyParser::error"
-  '';
-
-  build-system = [
-    pybind11
-    setuptools
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "libparse" ];
-
-  # Upstream ships this as "lln_libparse", not "libparse-python".
-  dontCheckPythonMetadata = true;
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Python library for parsing Yosys output";
-    homepage = "https://github.com/librelane/libparse-python";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ gonsolo ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/development/python-modules/lln-libparse/package.nix b/pkgs/development/python-modules/lln-libparse/package.nix
new file mode 100644
index 000000000000..0f0518aa804f
--- /dev/null
+++ b/pkgs/development/python-modules/lln-libparse/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  pybind11,
+  unstableGitUpdater,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "lln-libparse";
+  version = "0-unstable-2025-08-30";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "librelane";
+    repo = "libparse-python";
+    rev = "ff5b26da3d66affb60696fd6c4af7f8726729c8c";
+    fetchSubmodules = true;
+    hash = "sha256-H2UHh5RbxJ65yTbLybCEanl5qA4o0e/0rAQKmIhvXeQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace yosys/passes/techmap/libparse.cc \
+        --replace-fail \
+          "void LibertyParser::error" \
+          "__attribute__((weak)) void LibertyParser::error"
+  '';
+
+  build-system = [
+    pybind11
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "libparse" ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Python library for parsing Yosys output";
+    homepage = "https://github.com/librelane/libparse-python";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ gonsolo ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c32c656fbb15..c5d876c2178e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -389,6 +389,7 @@ mapAliases {
   libbs = throw "'libbs' has been replaced by 'declib', which uses a different Python module name"; # Added 2026-08-20
   libclang = clang; # added 2026-06-18
   libgpiod = gpiod; # added 2026-03-30
+  libparse-python = lib.warnOnInstantiate "'libparse-python' has been renamed to 'lln-libparse'" lln-libparse; # Added 2026-11-01
   libpyfoscam = throw "libpyfoscam was removed because Home Assistant switched to libpyfoscamcgi"; # added 2025-07-03
   libvirt = libvirt-python; # added 2026-07-20
   line_profiler = throw "'line_profiler' has been renamed to/replaced by 'line-profiler'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5baae667896..7f83ed1005eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9783,8 +9783,6 @@ self: super: with self; {
     }
   );
 
-  libparse-python = callPackage ../development/python-modules/libparse-python/package.nix { };
-
   libpass = callPackage ../development/python-modules/libpass { };
 
   libpcap = callPackage ../development/python-modules/libpcap {
@@ -10272,6 +10270,8 @@ self: super: with self; {
 
   llmx = callPackage ../development/python-modules/llmx { };
 
+  lln-libparse = callPackage ../development/python-modules/lln-libparse/package.nix { };
+
   llvmlite = callPackage ../development/python-modules/llvmlite {
     inherit (pkgs) cmake ninja;
   };
