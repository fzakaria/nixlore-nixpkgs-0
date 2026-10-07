From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyobjc-core: 11.1 -> 13.1
Date: Wed, 07 Oct 2026 21:00:49 +0000
Message-ID: <571501.patch.b3bbcf4f02f2@nixpkgs.nixlore.dev>
In-Reply-To: <571501@nixpkgs.nixlore.dev>
References: <571501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571501/commits/b3bbcf4f02f2e9c39841a56b93c9a6c44491e366
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ronaldoussoren/pyobjc/compare/v11.1...v13.1

Convert to finalAttrs, remove unused parameters, and use a shared patch for macOS tool paths across the framework packages.
---
 .../python-modules/pyobjc-core/default.nix    | 12 ++++----
 .../use-PATH-for-macOS-tools.patch            | 30 +++++++++++++++++++
 .../pyobjc-framework-AVFoundation/default.nix | 10 +------
 .../default.nix                               | 16 +++-------
 .../pyobjc-framework-Cocoa/default.nix        | 23 ++++----------
 .../pyobjc-framework-CoreAudio/default.nix    | 16 +++-------
 .../default.nix                               | 22 ++++----------
 .../pyobjc-framework-CoreMedia/default.nix    | 10 +------
 .../pyobjc-framework-CoreText/default.nix     | 16 +++-------
 .../pyobjc-framework-MediaPlayer/default.nix  | 10 +------
 .../pyobjc-framework-Quartz/default.nix       | 16 +++-------
 .../pyobjc-framework-Security/default.nix     | 16 +++-------
 .../pyobjc-framework-WebKit/default.nix       | 16 +++-------
 .../pyobjc-framework-libdispatch/default.nix  | 22 ++++----------
 14 files changed, 78 insertions(+), 157 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyobjc-core/use-PATH-for-macOS-tools.patch

diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
index e07a01289f74..a67c38c5cd6f 100644
--- a/pkgs/development/python-modules/pyobjc-core/default.nix
+++ b/pkgs/development/python-modules/pyobjc-core/default.nix
@@ -6,19 +6,19 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyobjc-core";
-  version = "11.1";
+  version = "13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ronaldoussoren";
     repo = "pyobjc";
-    tag = "v${version}";
-    hash = "sha256-2qPGJ/1hXf3k8AqVLr02fVIM9ziVG9NMrm3hN1de1Us=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-V4dvsN0Cej604dhrsXLla2CRREc+OnrMhN+USSqdR4I=";
   };
 
-  sourceRoot = "${src.name}/pyobjc-core";
+  sourceRoot = "${finalAttrs.src.name}/pyobjc-core";
 
   build-system = [ setuptools ];
 
@@ -45,4 +45,4 @@ buildPythonPackage rec {
     platforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [ samuela ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/pyobjc-core/use-PATH-for-macOS-tools.patch b/pkgs/development/python-modules/pyobjc-core/use-PATH-for-macOS-tools.patch
new file mode 100644
index 000000000000..551d02e42379
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-core/use-PATH-for-macOS-tools.patch
@@ -0,0 +1,30 @@
+diff --git a/pyobjc_setup.py b/pyobjc_setup.py
+index 2992c01fe..0dfff5d03 100644
+--- a/pyobjc_setup.py
++++ b/pyobjc_setup.py
+@@ -278,7 +278,7 @@ def get_os_level():
+     # to retrieve the version in-process will retrieve a compatibility
+     # version when compiled with an SDK older than 11.0.
+     v = (
+-        subprocess.check_output(["/usr/bin/sw_vers", "-productVersion"])
++        subprocess.check_output(["sw_vers", "-productVersion"])
+         .decode()
+         .strip()
+     )
+@@ -439,7 +439,7 @@ def _fixup_compiler(use_ccache):
+         # Default compiler is not usable, try finding 'clang'
+         cc = _find_executable("clang")
+         if cc is None:
+-            cc = os.popen("/usr/bin/xcrun -find clang").read()
++            cc = os.popen("xcrun -find clang").read()
+ 
+     if not cc:
+         raise SystemExit("Cannot locate compiler candidate")
+@@ -534,6 +534,6 @@ def Extension(*args, **kwds):
+         # We're likely on a system with the Xcode Command Line Tools.
+         # Explicitly use the most recent SDK to avoid compile problems.
+         data = subprocess.check_output(
+-            ["/usr/bin/xcrun", "-sdk", "macosx", "--show-sdk-path"],
++            ["xcrun", "-sdk", "macosx", "--show-sdk-path"],
+             text=True,
+         ).strip()
diff --git a/pkgs/development/python-modules/pyobjc-framework-AVFoundation/default.nix b/pkgs/development/python-modules/pyobjc-framework-AVFoundation/default.nix
index 638b6fdfb40f..2fb2524c234e 100644
--- a/pkgs/development/python-modules/pyobjc-framework-AVFoundation/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-AVFoundation/default.nix
@@ -26,15 +26,7 @@ buildPythonPackage rec {
     darwin.DarwinTools # sw_vers
   ];
 
-  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
-  # cannot just pull that diff with fetchpatch due to https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727.
-  postPatch = ''
-    substituteInPlace pyobjc_setup.py \
-      --replace-fail "-buildversion" "-buildVersion" \
-      --replace-fail "-productversion" "-productVersion" \
-      --replace-fail "/usr/bin/sw_vers" "sw_vers" \
-      --replace-fail "/usr/bin/xcrun" "xcrun"
-  '';
+  patches = [ ../pyobjc-core/use-PATH-for-macOS-tools.patch ];
 
   dependencies = [
     pyobjc-core
diff --git a/pkgs/development/python-modules/pyobjc-framework-ApplicationServices/default.nix b/pkgs/development/python-modules/pyobjc-framework-ApplicationServices/default.nix
index c6df11fc9dc4..c7b0546003d0 100644
--- a/pkgs/development/python-modules/pyobjc-framework-ApplicationServices/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-ApplicationServices/default.nix
@@ -9,13 +9,13 @@
   lib,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyobjc-framework-ApplicationServices";
   pyproject = true;
 
   inherit (pyobjc-core) version src;
 
-  sourceRoot = "${src.name}/pyobjc-framework-ApplicationServices";
+  sourceRoot = "${finalAttrs.src.name}/pyobjc-framework-ApplicationServices";
 
   build-system = [ setuptools ];
 
@@ -25,15 +25,7 @@ buildPythonPackage rec {
     darwin.DarwinTools # sw_vers
   ];
 
-  # Same workaround as pyobjc-framework-Quartz; see
-  # https://github.com/ronaldoussoren/pyobjc/pull/641.
-  postPatch = ''
-    substituteInPlace pyobjc_setup.py \
-      --replace-fail "-buildversion" "-buildVersion" \
-      --replace-fail "-productversion" "-productVersion" \
-      --replace-fail "/usr/bin/sw_vers" "sw_vers" \
-      --replace-fail "/usr/bin/xcrun" "xcrun"
-  '';
+  patches = [ ../pyobjc-core/use-PATH-for-macOS-tools.patch ];
 
   dependencies = [
     pyobjc-core
@@ -59,4 +51,4 @@ buildPythonPackage rec {
     platforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [ l1n ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix b/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
index f6af5aca2f54..3f52bf7a6841 100644
--- a/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
@@ -1,41 +1,28 @@
 {
   buildPythonPackage,
   darwin,
-  fetchFromGitHub,
   lib,
   pyobjc-core,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyobjc-framework-Cocoa";
   pyproject = true;
 
   inherit (pyobjc-core) version src;
 
-  patches = pyobjc-core.patches or [ ];
-
-  sourceRoot = "${src.name}/pyobjc-framework-Cocoa";
+  sourceRoot = "${finalAttrs.src.name}/pyobjc-framework-Cocoa";
 
   build-system = [ setuptools ];
 
-  buildInputs = [
-    darwin.libffi
-  ];
+  buildInputs = [ darwin.libffi ];
 
   nativeBuildInputs = [
     darwin.DarwinTools # sw_vers
   ];
 
-  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
-  # cannot just pull that diff with fetchpatch due to https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727.
-  postPatch = ''
-    substituteInPlace pyobjc_setup.py \
-      --replace-fail "-buildversion" "-buildVersion" \
-      --replace-fail "-productversion" "-productVersion" \
-      --replace-fail "/usr/bin/sw_vers" "sw_vers" \
-      --replace-fail "/usr/bin/xcrun" "xcrun"
-  '';
+  patches = [ ../pyobjc-core/use-PATH-for-macOS-tools.patch ];
 
   dependencies = [ pyobjc-core ];
 
@@ -59,4 +46,4 @@ buildPythonPackage rec {
     platforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [ samuela ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreAudio/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreAudio/default.nix
index 13a914ffa56b..d4973c41398e 100644
--- a/pkgs/development/python-modules/pyobjc-framework-CoreAudio/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-CoreAudio/default.nix
@@ -7,13 +7,13 @@
   lib,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyobjc-framework-CoreAudio";
   pyproject = true;
 
   inherit (pyobjc-core) version src;
 
-  sourceRoot = "${src.name}/pyobjc-framework-CoreAudio";
+  sourceRoot = "${finalAttrs.src.name}/pyobjc-framework-CoreAudio";
 
   build-system = [ setuptools ];
 
@@ -23,15 +23,7 @@ buildPythonPackage rec {
     darwin.DarwinTools # sw_vers
   ];
 
-  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
-  # cannot just pull that diff with fetchpatch due to https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727.
-  postPatch = ''
-    substituteInPlace pyobjc_setup.py \
-      --replace-fail "-buildversion" "-buildVersion" \
-      --replace-fail "-productversion" "-productVersion" \
-      --replace-fail "/usr/bin/sw_vers" "sw_vers" \
-      --replace-fail "/usr/bin/xcrun" "xcrun"
-  '';
+  patches = [ ../pyobjc-core/use-PATH-for-macOS-tools.patch ];
 
   dependencies = [
     pyobjc-core
@@ -55,4 +47,4 @@ buildPythonPackage rec {
     platforms = lib.platforms.darwin;
     maintainers = [ ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix
index ac702d1d3160..c7edd7fa8045 100644
--- a/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix
@@ -1,7 +1,6 @@
 {
   buildPythonPackage,
   darwin,
-  fetchFromGitHub,
   lib,
   pyobjc-core,
   pyobjc-framework-Cocoa,
@@ -9,21 +8,17 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyobjc-framework-CoreBluetooth";
   pyproject = true;
 
   inherit (pyobjc-core) version src;
 
-  patches = pyobjc-core.patches or [ ];
-
-  sourceRoot = "${src.name}/pyobjc-framework-CoreBluetooth";
+  sourceRoot = "${finalAttrs.src.name}/pyobjc-framework-CoreBluetooth";
 
   build-system = [ setuptools ];
 
-  buildInputs = [
-    darwin.libffi
-  ];
+  buildInputs = [ darwin.libffi ];
 
   nativeBuildInputs = [
     darwin.DarwinTools # sw_vers
@@ -33,14 +28,7 @@ buildPythonPackage rec {
     unittestCheckHook
   ];
 
-  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
-  # cannot just pull that diff with fetchpatch due to https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727.
-  postPatch = ''
-    substituteInPlace pyobjc_setup.py \
-      --replace-fail "-buildversion" "-buildVersion" \
-      --replace-fail "-productversion" "-productVersion" \
-      --replace-fail "/usr/bin/" ""
-  '';
+  patches = [ ../pyobjc-core/use-PATH-for-macOS-tools.patch ];
 
   dependencies = [
     pyobjc-core
@@ -63,4 +51,4 @@ buildPythonPackage rec {
     platforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [ prusnak ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreMedia/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreMedia/default.nix
index 6af73f28f755..0e383a861ab0 100644
--- a/pkgs/development/python-modules/pyobjc-framework-CoreMedia/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-CoreMedia/default.nix
@@ -23,15 +23,7 @@ buildPythonPackage rec {
     darwin.DarwinTools # sw_vers
   ];
 
-  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
-  # cannot just pull that diff with fetchpatch due to https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727.
-  postPatch = ''
-    substituteInPlace pyobjc_setup.py \
-      --replace-fail "-buildversion" "-buildVersion" \
-      --replace-fail "-productversion" "-productVersion" \
-      --replace-fail "/usr/bin/sw_vers" "sw_vers" \
-      --replace-fail "/usr/bin/xcrun" "xcrun"
-  '';
+  patches = [ ../pyobjc-core/use-PATH-for-macOS-tools.patch ];
 
   dependencies = [
     pyobjc-core
diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreText/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreText/default.nix
index 7a5fed7c016e..739ddbd6d192 100644
--- a/pkgs/development/python-modules/pyobjc-framework-CoreText/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-CoreText/default.nix
@@ -8,13 +8,13 @@
   lib,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyobjc-framework-CoreText";
   pyproject = true;
 
   inherit (pyobjc-core) version src;
 
-  sourceRoot = "${src.name}/pyobjc-framework-CoreText";
+  sourceRoot = "${finalAttrs.src.name}/pyobjc-framework-CoreText";
 
   build-system = [ setuptools ];
 
@@ -24,15 +24,7 @@ buildPythonPackage rec {
     darwin.DarwinTools # sw_vers
   ];
 
-  # Same workaround as pyobjc-framework-Quartz; see
-  # https://github.com/ronaldoussoren/pyobjc/pull/641.
-  postPatch = ''
-    substituteInPlace pyobjc_setup.py \
-      --replace-fail "-buildversion" "-buildVersion" \
-      --replace-fail "-productversion" "-productVersion" \
-      --replace-fail "/usr/bin/sw_vers" "sw_vers" \
-      --replace-fail "/usr/bin/xcrun" "xcrun"
-  '';
+  patches = [ ../pyobjc-core/use-PATH-for-macOS-tools.patch ];
 
   dependencies = [
     pyobjc-core
@@ -56,4 +48,4 @@ buildPythonPackage rec {
     platforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [ l1n ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/pyobjc-framework-MediaPlayer/default.nix b/pkgs/development/python-modules/pyobjc-framework-MediaPlayer/default.nix
index daeb433e799c..43ad2329c2ec 100644
--- a/pkgs/development/python-modules/pyobjc-framework-MediaPlayer/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-MediaPlayer/default.nix
@@ -23,15 +23,7 @@ buildPythonPackage rec {
     darwin.DarwinTools # sw_vers
   ];
 
-  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
-  # cannot just pull that diff with fetchpatch due to https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727.
-  postPatch = ''
-    substituteInPlace pyobjc_setup.py \
-      --replace-fail "-buildversion" "-buildVersion" \
-      --replace-fail "-productversion" "-productVersion" \
-      --replace-fail "/usr/bin/sw_vers" "sw_vers" \
-      --replace-fail "/usr/bin/xcrun" "xcrun"
-  '';
+  patches = [ ../pyobjc-core/use-PATH-for-macOS-tools.patch ];
 
   dependencies = [
     pyobjc-core
diff --git a/pkgs/development/python-modules/pyobjc-framework-Quartz/default.nix b/pkgs/development/python-modules/pyobjc-framework-Quartz/default.nix
index b3333494c09d..b5ce387508c1 100644
--- a/pkgs/development/python-modules/pyobjc-framework-Quartz/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-Quartz/default.nix
@@ -7,13 +7,13 @@
   lib,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyobjc-framework-Quartz";
   pyproject = true;
 
   inherit (pyobjc-core) version src;
 
-  sourceRoot = "${src.name}/pyobjc-framework-Quartz";
+  sourceRoot = "${finalAttrs.src.name}/pyobjc-framework-Quartz";
 
   build-system = [ setuptools ];
 
@@ -23,15 +23,7 @@ buildPythonPackage rec {
     darwin.DarwinTools # sw_vers
   ];
 
-  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
-  # cannot just pull that diff with fetchpatch due to https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727.
-  postPatch = ''
-    substituteInPlace pyobjc_setup.py \
-      --replace-fail "-buildversion" "-buildVersion" \
-      --replace-fail "-productversion" "-productVersion" \
-      --replace-fail "/usr/bin/sw_vers" "sw_vers" \
-      --replace-fail "/usr/bin/xcrun" "xcrun"
-  '';
+  patches = [ ../pyobjc-core/use-PATH-for-macOS-tools.patch ];
 
   dependencies = [
     pyobjc-core
@@ -55,4 +47,4 @@ buildPythonPackage rec {
     platforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [ xyenon ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/pyobjc-framework-Security/default.nix b/pkgs/development/python-modules/pyobjc-framework-Security/default.nix
index 15012555150d..f80dcfdb6fbc 100644
--- a/pkgs/development/python-modules/pyobjc-framework-Security/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-Security/default.nix
@@ -7,13 +7,13 @@
   lib,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyobjc-framework-Security";
   pyproject = true;
 
   inherit (pyobjc-core) version src;
 
-  sourceRoot = "${src.name}/pyobjc-framework-Security";
+  sourceRoot = "${finalAttrs.src.name}/pyobjc-framework-Security";
 
   build-system = [ setuptools ];
 
@@ -23,15 +23,7 @@ buildPythonPackage rec {
     darwin.DarwinTools # sw_vers
   ];
 
-  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
-  # cannot just pull that diff with fetchpatch due to https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727.
-  postPatch = ''
-    substituteInPlace pyobjc_setup.py \
-      --replace-fail "-buildversion" "-buildVersion" \
-      --replace-fail "-productversion" "-productVersion" \
-      --replace-fail "/usr/bin/sw_vers" "sw_vers" \
-      --replace-fail "/usr/bin/xcrun" "xcrun"
-  '';
+  patches = [ ../pyobjc-core/use-PATH-for-macOS-tools.patch ];
 
   dependencies = [
     pyobjc-core
@@ -55,4 +47,4 @@ buildPythonPackage rec {
     platforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [ xyenon ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/pyobjc-framework-WebKit/default.nix b/pkgs/development/python-modules/pyobjc-framework-WebKit/default.nix
index 4f76fab4ca81..16a6bae717b6 100644
--- a/pkgs/development/python-modules/pyobjc-framework-WebKit/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-WebKit/default.nix
@@ -7,13 +7,13 @@
   lib,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyobjc-framework-WebKit";
   pyproject = true;
 
   inherit (pyobjc-core) version src;
 
-  sourceRoot = "${src.name}/pyobjc-framework-WebKit";
+  sourceRoot = "${finalAttrs.src.name}/pyobjc-framework-WebKit";
 
   build-system = [ setuptools ];
 
@@ -23,15 +23,7 @@ buildPythonPackage rec {
     darwin.DarwinTools # sw_vers
   ];
 
-  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
-  # cannot just pull that diff with fetchpatch due to https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727.
-  postPatch = ''
-    substituteInPlace pyobjc_setup.py \
-      --replace-fail "-buildversion" "-buildVersion" \
-      --replace-fail "-productversion" "-productVersion" \
-      --replace-fail "/usr/bin/sw_vers" "sw_vers" \
-      --replace-fail "/usr/bin/xcrun" "xcrun"
-  '';
+  patches = [ ../pyobjc-core/use-PATH-for-macOS-tools.patch ];
 
   dependencies = [
     pyobjc-core
@@ -56,4 +48,4 @@ buildPythonPackage rec {
     platforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [ xyenon ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/pyobjc-framework-libdispatch/default.nix b/pkgs/development/python-modules/pyobjc-framework-libdispatch/default.nix
index 40035e9d8dfe..470cf47108db 100644
--- a/pkgs/development/python-modules/pyobjc-framework-libdispatch/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-libdispatch/default.nix
@@ -1,7 +1,6 @@
 {
   buildPythonPackage,
   darwin,
-  fetchFromGitHub,
   lib,
   pyobjc-core,
   pyobjc-framework-Cocoa,
@@ -9,21 +8,17 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyobjc-framework-libdispatch";
   pyproject = true;
 
   inherit (pyobjc-core) version src;
 
-  patches = pyobjc-core.patches or [ ];
-
-  sourceRoot = "${src.name}/pyobjc-framework-libdispatch";
+  sourceRoot = "${finalAttrs.src.name}/pyobjc-framework-libdispatch";
 
   build-system = [ setuptools ];
 
-  buildInputs = [
-    darwin.libffi
-  ];
+  buildInputs = [ darwin.libffi ];
 
   nativeBuildInputs = [
     darwin.DarwinTools # sw_vers
@@ -33,14 +28,7 @@ buildPythonPackage rec {
     unittestCheckHook
   ];
 
-  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
-  # cannot just pull that diff with fetchpatch due to https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727.
-  postPatch = ''
-    substituteInPlace pyobjc_setup.py \
-      --replace-fail "-buildversion" "-buildVersion" \
-      --replace-fail "-productversion" "-productVersion" \
-      --replace-fail "/usr/bin/" ""
-  '';
+  patches = [ ../pyobjc-core/use-PATH-for-macOS-tools.patch ];
 
   dependencies = [
     pyobjc-core
@@ -64,4 +52,4 @@ buildPythonPackage rec {
     platforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [ prusnak ];
   };
-}
+})
