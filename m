From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/38] yakut: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:52 +0000
Message-ID: <532002.patch.ab9726fe5f49@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/ab9726fe5f49247ab74c8738ca30b5f796d590a3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 877e629311ff58a4ecba08c996f010f9138bd58b)
---
 pkgs/by-name/ya/yakut/package.nix             | 51 +++++++++++++++++++
 pkgs/development/tools/misc/yakut/default.nix | 51 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 51 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/ya/yakut/package.nix
 delete mode 100644 pkgs/development/tools/misc/yakut/default.nix

diff --git a/pkgs/by-name/ya/yakut/package.nix b/pkgs/by-name/ya/yakut/package.nix
new file mode 100644
index 000000000000..12bd27538ddc
--- /dev/null
+++ b/pkgs/by-name/ya/yakut/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchPypi,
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
+
+  dependencies = with python3Packages; [
+    click
+    coloredlogs
+    psutil
+    pycyphal
+    ruamel-yaml
+    requests
+    scipy
+    simplejson
+  ];
+
+  optional-dependencies.joystick = with python3Packages; [
+    pysdl2
+    mido
+    python-rtmidi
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
index 12bd27538ddc..000000000000
--- a/pkgs/development/tools/misc/yakut/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  python3Packages,
-  fetchPypi,
-}:
-
-python3Packages.buildPythonApplication rec {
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
-
-  dependencies = with python3Packages; [
-    click
-    coloredlogs
-    psutil
-    pycyphal
-    ruamel-yaml
-    requests
-    scipy
-    simplejson
-  ];
-
-  optional-dependencies.joystick = with python3Packages; [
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
index dce50e901003..41b19343bcb7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5098,8 +5098,6 @@ with pkgs;
 
   ansible-builder = with python3Packages; toPythonApplication ansible-builder;
 
-  yakut = callPackage ../development/tools/misc/yakut { };
-
   ### DEVELOPMENT / TOOLS / LANGUAGE-SERVERS
 
   inherit (callPackages ../development/tools/language-servers/nixd { }) nixf nixt nixd;
