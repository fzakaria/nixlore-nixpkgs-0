From: "f" <socials.fl@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vncdotool: move out of python3Packages to pkgs/by-name
Date: Thu, 23 Apr 2026 19:05:53 +0000
Message-ID: <512872.patch.848850dae00c@nixpkgs.nixlore.dev>
In-Reply-To: <512872@nixpkgs.nixlore.dev>
References: <512872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512872/commits/848850dae00c66eef2d7770cf98fbeceea38f983
X-GitHub-Login: crbyxwpzfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vncdotool is a command line VNC client that is not used as a library by
any other package, so it does not need to live in python3Packages.

Move it to pkgs/by-name/vn/vncdotool/package.nix and build it with
python3Packages.buildPythonApplication instead of exposing a Python
module wrapped with toPythonApplication at the top level. This drops
python3Packages.vncdotool and the top-level wrapper in all-packages.nix.

The python3Packages.vncdo alias becomes a throw, since python-aliases.nix
evaluates with the Python package set in scope and can no longer refer to
the top-level attribute. The pkgs.vncdo alias is unaffected.

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/by-name/vn/vncdotool/package.nix         | 56 +++++++++++++++++
 .../python-modules/vncdotool/default.nix      | 62 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-aliases.nix             |  2 +-
 pkgs/top-level/python-packages.nix            |  2 -
 5 files changed, 57 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/vn/vncdotool/package.nix
 delete mode 100644 pkgs/development/python-modules/vncdotool/default.nix

diff --git a/pkgs/by-name/vn/vncdotool/package.nix b/pkgs/by-name/vn/vncdotool/package.nix
new file mode 100644
index 000000000000..58126d45d1bb
--- /dev/null
+++ b/pkgs/by-name/vn/vncdotool/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "vncdotool";
+  version = "1.3.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sibson";
+    repo = "vncdotool";
+    tag = "v${version}";
+    hash = "sha256-CXxuaAi/B7NiGp1dhhe7iBw0qOdPfsKg7zMMwavGCW8=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    pillow
+    cryptography
+    twisted
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pexpect
+    pytestCheckHook
+    pyvirtualdisplay
+  ];
+
+  #  Disable integration tests that require LibVNCServer examples.
+  #  The pure Nix sandbox prohibits vncdotool to download these.
+  #
+  #  libvncserver outputs do not include examples since upstream
+  #  LibVNCServer does not easily provide examples.
+  #
+  #  Perhaps a Patch to tests/functional/libvncserver.py to provide
+  #  LibVNCServer examples via eg. LIBVNCSERVER_DIR is a solution.
+  disabledTestPaths = [ "tests/functional" ];
+
+  pythonImportsCheck = [ "vncdotool" ];
+
+  meta = {
+    description = "Command line VNC client and Python library";
+    homepage = "https://github.com/sibson/vncdotool";
+    changelog = "https://github.com/sibson/vncdotool/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "vncdo";
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/development/python-modules/vncdotool/default.nix b/pkgs/development/python-modules/vncdotool/default.nix
deleted file mode 100644
index 83432c243a65..000000000000
--- a/pkgs/development/python-modules/vncdotool/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pexpect,
-  pillow,
-  cryptography,
-  pytestCheckHook,
-  pyvirtualdisplay,
-  setuptools,
-  twisted,
-}:
-
-buildPythonPackage rec {
-  pname = "vncdotool";
-  version = "1.3.0";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "sibson";
-    repo = "vncdotool";
-    tag = "v${version}";
-    hash = "sha256-CXxuaAi/B7NiGp1dhhe7iBw0qOdPfsKg7zMMwavGCW8=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    pillow
-    cryptography
-    twisted
-  ];
-
-  nativeCheckInputs = [
-    pexpect
-    pytestCheckHook
-    pyvirtualdisplay
-  ];
-
-  #  Disable integration tests that require LibVNCServer examples.
-  #  The pure Nix sandbox prohibits vncdotool to download these.
-  #
-  #  libvncserver outputs do not include examples since upstream
-  #  LibVNCServer does not easily provide examples.
-  #
-  #  Perhaps a Patch to tests/functional/libvncserver.py to provide
-  #  LibVNCServer examples via eg. LIBVNCSERVER_DIR is a solution.
-  disabledTestPaths = [ "tests/functional" ];
-
-  pythonImportsCheck = [ "vncdotool" ];
-
-  meta = {
-    description = "Command line VNC client and Python library";
-    homepage = "https://github.com/sibson/vncdotool";
-    changelog = "https://github.com/sibson/vncdotool/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "vncdo";
-    platforms = with lib.platforms; linux ++ darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35b23ad6b69a..255d061e398f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3002,8 +3002,6 @@ with pkgs;
 
   vinyl-cache = vinyl-cache_9;
 
-  vncdotool = with python3Packages; toPythonApplication vncdotool;
-
   # An alias to work around the splicing incidents
   # Related:
   # https://github.com/NixOS/nixpkgs/issues/204303
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b25dd07de114..4d59e8218aeb 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -753,7 +753,7 @@ mapAliases {
   vcver = throw "vcver has been removed, since it was an unused leaf package"; # added 2025-08-25
   vega_datasets = throw "'vega_datasets' has been renamed to/replaced by 'vega-datasets'"; # Converted to throw 2025-10-29
   ViennaRNA = throw "'ViennaRNA' has been renamed to/replaced by 'viennarna'"; # Converted to throw 2025-10-29
-  vncdo = vncdotool; # Added 2026-06-30
+  vncdo = throw "'python3Packages.vncdo' has been moved to top-level as 'vncdotool'"; # Added 2026-08-23
   volvooncall = throw "'volvooncall' was removed because Home Assistant dropped the integration"; # added 2026-07-20
   vqgan-jax = throw "'vqgan-jax' has been removed, as it was unmaintained upstream and has unclear license"; # Added 2026-08-07
   vulcan-api = throw "vulcan-api has been removed. Their API has changed and they don't allow access from unofficial software anymore."; # added 2025-09-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9287a68a3757..73b6820ca557 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22253,8 +22253,6 @@ self: super: with self; {
 
   vmprof = callPackage ../development/python-modules/vmprof { };
 
-  vncdotool = callPackage ../development/python-modules/vncdotool { };
-
   vnoise = callPackage ../development/python-modules/vnoise { };
 
   vobject = callPackage ../development/python-modules/vobject { };
