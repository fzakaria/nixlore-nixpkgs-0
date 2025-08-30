From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.i3ipc: refactor
Date: Sat, 30 Aug 2025 22:00:20 +0000
Message-ID: <438729.patch.3d53ad129b68@nixpkgs.nixlore.dev>
In-Reply-To: <438729@nixpkgs.nixlore.dev>
References: <438729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438729/commits/3d53ad129b680202045ecc77bd36d273577268f3
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/i3ipc/default.nix          | 62 ++++++++++---------
 1 file changed, 34 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
index 0b8411d7abe3..c3458c3bc98f 100644
--- a/pkgs/development/python-modules/i3ipc/default.nix
+++ b/pkgs/development/python-modules/i3ipc/default.nix
@@ -2,28 +2,28 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  xorg,
-  pytest,
+  coreutils,
+  setuptools,
+  xlib,
+  fontconfig,
+  pytestCheckHook,
   pytest-asyncio,
   pytest-timeout,
   pytest-xvfb,
   i3,
-  xlib,
-  xdpyinfo,
-  makeFontsConf,
-  coreutils,
+  xorg,
 }:
 
 buildPythonPackage rec {
   pname = "i3ipc";
   version = "2.2.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "acrisci";
+    owner = "altdesktop";
     repo = "i3ipc-python";
-    rev = "v${version}";
-    sha256 = "13bzs9dcv27czpnnbgz7a037lm8h991c8gk0qzzk5mq5yak24715";
+    tag = "v${version}";
+    hash = "sha256-JRwipvIF1zL/x2A+xEJKEFV6BlDnv2Xt/eyIzVrSf40=";
   };
 
   patches = [
@@ -33,34 +33,40 @@ buildPythonPackage rec {
     ./fix-async-tests.patch
   ];
 
-  propagatedBuildInputs = [ xlib ];
+  postPatch = ''
+    substituteInPlace test/i3.config \
+      --replace-fail /bin/true ${coreutils}/bin/true
+  '';
+
+  build-system = [ setuptools ];
+  dependencies = [ xlib ];
+
+  # Fontconfig error: Cannot load default config file
+  env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
 
-  fontsConf = makeFontsConf { fontDirectories = [ ]; };
-  FONTCONFIG_FILE = fontsConf; # Fontconfig error: Cannot load default config file
   nativeCheckInputs = [
-    pytest
+    pytestCheckHook
     pytest-asyncio
-    xdpyinfo
     pytest-timeout
     pytest-xvfb
-    xorg.xvfb
     i3
+    xorg.xdpyinfo
+    xorg.xvfb
   ];
 
-  postPatch = ''
-    substituteInPlace test/i3.config \
-      --replace /bin/true ${coreutils}/bin/true
-  '';
+  disabledTestPaths = [
+    # Timeout
+    "test/test_shutdown_event.py::TestShutdownEvent::test_shutdown_event_reconnect"
+    "test/aio/test_shutdown_event.py::TestShutdownEvent::test_shutdown_event_reconnect"
+  ];
 
-  checkPhase = ''
-    py.test --ignore=test/aio/test_shutdown_event.py \
-            --ignore=test/test_shutdown_event.py
-  '';
+  pythonImportsCheck = [ "i3ipc" ];
 
-  meta = with lib; {
+  meta = {
     description = "Improved Python library to control i3wm and sway";
-    homepage = "https://github.com/acrisci/i3ipc-python";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ vanzef ];
+    homepage = "https://github.com/altdesktop/i3ipc-python";
+    changelog = "https://github.com/altdesktop/i3ipc-python/releases/tag/${src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ vanzef ];
   };
 }
