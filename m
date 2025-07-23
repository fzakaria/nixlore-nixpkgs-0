From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpremote: migrate to by-name
Date: Wed, 23 Jul 2025 13:59:04 +0000
Message-ID: <427754.patch.f3f1b8113c33@nixpkgs.nixlore.dev>
In-Reply-To: <427754@nixpkgs.nixlore.dev>
References: <427754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427754/commits/f3f1b8113c33b122a9cbe4ae9df2f81c2d8e943f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mpremote: refactor package definitions and meta
---
 pkgs/by-name/mp/mpremote/package.nix | 39 ++++++++++++++++++++++++
 pkgs/tools/misc/mpremote/default.nix | 44 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 39 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/mp/mpremote/package.nix
 delete mode 100644 pkgs/tools/misc/mpremote/default.nix

diff --git a/pkgs/by-name/mp/mpremote/package.nix b/pkgs/by-name/mp/mpremote/package.nix
new file mode 100644
index 000000000000..d8cb1ade3e61
--- /dev/null
+++ b/pkgs/by-name/mp/mpremote/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "mpremote";
+  version = "1.25.0";
+
+  src = fetchFromGitHub {
+    owner = "micropython";
+    repo = "micropython";
+    tag = "v${version}";
+    hash = "sha256-Hk/DHMb9U/mLLVRKe+K3u5snxzW5BW3+bYRPFEAmUBQ=";
+  };
+  sourceRoot = "${src.name}/tools/mpremote";
+  format = "pyproject";
+
+  nativeBuildInputs = with python3Packages; [
+    hatchling
+    hatch-requirements-txt
+    hatch-vcs
+  ];
+  dependencies = with python3Packages; [
+    pyserial
+    importlib-metadata
+  ];
+
+  pythonImportsCheck = [ "mpremote" ];
+
+  meta = {
+    description = "Integrated set of utilities to remotely interact with and automate a MicroPython device over a serial connection";
+    homepage = "https://github.com/micropython/micropython/blob/master/tools/mpremote/README.md";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ _999eagle ];
+    mainProgram = "mpremote";
+  };
+}
diff --git a/pkgs/tools/misc/mpremote/default.nix b/pkgs/tools/misc/mpremote/default.nix
deleted file mode 100644
index e71a89e492a9..000000000000
--- a/pkgs/tools/misc/mpremote/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  hatchling,
-  hatch-requirements-txt,
-  hatch-vcs,
-  pyserial,
-  importlib-metadata,
-}:
-buildPythonApplication rec {
-  pname = "mpremote";
-  version = "1.25.0";
-
-  src = fetchFromGitHub {
-    owner = "micropython";
-    repo = "micropython";
-    tag = "v${version}";
-    hash = "sha256-Hk/DHMb9U/mLLVRKe+K3u5snxzW5BW3+bYRPFEAmUBQ=";
-  };
-  sourceRoot = "${src.name}/tools/mpremote";
-  format = "pyproject";
-
-  nativeBuildInputs = [
-    hatchling
-    hatch-requirements-txt
-    hatch-vcs
-  ];
-  propagatedBuildInputs = [
-    pyserial
-    importlib-metadata
-  ];
-
-  pythonImportsCheck = [ "mpremote" ];
-
-  meta = with lib; {
-    description = "Integrated set of utilities to remotely interact with and automate a MicroPython device over a serial connection";
-    homepage = "https://github.com/micropython/micropython/blob/master/tools/mpremote/README.md";
-    platforms = platforms.unix;
-    license = licenses.mit;
-    maintainers = with maintainers; [ _999eagle ];
-    mainProgram = "mpremote";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f4de0910ec4..613c7a51e5e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1108,8 +1108,6 @@ with pkgs;
 
   mkosi-full = mkosi.override { withQemu = true; };
 
-  mpremote = python3Packages.callPackage ../tools/misc/mpremote { };
-
   mpy-utils = python3Packages.callPackage ../tools/misc/mpy-utils { };
 
   networkd-notify = python3Packages.callPackage ../tools/networking/networkd-notify {
