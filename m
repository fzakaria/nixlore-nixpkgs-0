From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/43] yakut: migrate to by-name
Date: Mon, 11 May 2026 22:15:51 +0000
Message-ID: <519173.patch.13d526323633@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/13d52632363367515dcf67ff5f08773c3a6de905
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yakut/package.nix             | 49 +++++++++++++++
 pkgs/development/tools/misc/yakut/default.nix | 60 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 49 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/ya/yakut/package.nix
 delete mode 100644 pkgs/development/tools/misc/yakut/default.nix

diff --git a/pkgs/by-name/ya/yakut/package.nix b/pkgs/by-name/ya/yakut/package.nix
new file mode 100644
index 000000000000..2c861eb80f7c
--- /dev/null
+++ b/pkgs/by-name/ya/yakut/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  stdenv,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "yakut";
+  version = "0.14.2";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Z/lzUZwUKQne0iGRPvXiATPgegoSbNE4GBgU+i6H5q0=";
+  };
+
+  buildInputs = [
+    (lib.getLib stdenv.cc.cc)
+  ];
+  dependencies = [
+    python3Packages.click
+    python3Packages.coloredlogs
+    python3Packages.psutil
+    python3Packages.pycyphal
+    python3Packages.ruamel-yaml
+    python3Packages.requests
+    python3Packages.scipy
+    python3Packages.simplejson
+  ];
+  optional-dependencies.joystick = [
+    python3Packages.pysdl2
+    python3Packages.mido
+    python3Packages.python-rtmidi
+  ];
+
+  # All these require extra permissions and/or actual hardware connected
+  doCheck = false;
+
+  meta = {
+    description = "Simple CLI tool for diagnostics and debugging of Cyphal networks";
+    longDescription = ''
+      Yakút is a simple cross-platform command-line interface (CLI) tool for diagnostics and debugging of Cyphal networks. By virtue of being based on PyCyphal, Yakut supports all Cyphal transports (UDP, serial, CAN, ...) and is compatible with all major features of the protocol. It is designed to be usable with GNU/Linux, Windows, and macOS.
+    '';
+    homepage = "https://github.com/OpenCyphal/yakut/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kip93 ];
+  };
+}
diff --git a/pkgs/development/tools/misc/yakut/default.nix b/pkgs/development/tools/misc/yakut/default.nix
deleted file mode 100644
index 5380c7e1d6ff..000000000000
--- a/pkgs/development/tools/misc/yakut/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  stdenv,
-  click,
-  coloredlogs,
-  mido,
-  psutil,
-  pycyphal,
-  pysdl2,
-  python-rtmidi,
-  ruamel-yaml,
-  requests,
-  scipy,
-  simplejson,
-}:
-
-buildPythonApplication rec {
-  pname = "yakut";
-  version = "0.14.2";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Z/lzUZwUKQne0iGRPvXiATPgegoSbNE4GBgU+i6H5q0=";
-  };
-
-  buildInputs = [
-    (lib.getLib stdenv.cc.cc)
-  ];
-  dependencies = [
-    click
-    coloredlogs
-    psutil
-    pycyphal
-    ruamel-yaml
-    requests
-    scipy
-    simplejson
-  ];
-  optional-dependencies.joystick = [
-    pysdl2
-    mido
-    python-rtmidi
-  ];
-
-  # All these require extra permissions and/or actual hardware connected
-  doCheck = false;
-
-  meta = {
-    description = "Simple CLI tool for diagnostics and debugging of Cyphal networks";
-    longDescription = ''
-      Yakút is a simple cross-platform command-line interface (CLI) tool for diagnostics and debugging of Cyphal networks. By virtue of being based on PyCyphal, Yakut supports all Cyphal transports (UDP, serial, CAN, ...) and is compatible with all major features of the protocol. It is designed to be usable with GNU/Linux, Windows, and macOS.
-    '';
-    homepage = "https://github.com/OpenCyphal/yakut/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kip93 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ca1df695131..a3f65281a290 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5153,8 +5153,6 @@ with pkgs;
 
   ansible-builder = with python3Packages; toPythonApplication ansible-builder;
 
-  yakut = python3Packages.callPackage ../development/tools/misc/yakut { };
-
   ### DEVELOPMENT / TOOLS / LANGUAGE-SERVERS
 
   inherit (callPackages ../development/tools/language-servers/nixd { }) nixf nixt nixd;
