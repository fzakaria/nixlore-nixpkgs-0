From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.pywlroots: drop
Date: Wed, 25 Feb 2026 15:56:45 +0000
Message-ID: <494077.patch.180ce0562e39@nixpkgs.nixlore.dev>
In-Reply-To: <494077@nixpkgs.nixlore.dev>
References: <494077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494077/commits/180ce0562e39be18669b7c80b6051d0c6ac0ad9a
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was added for qtile in #141866, but qtile stopped using it and it is
still stuck on the old wlroots-0.17 release, one of the last things in
Nixpkgs that is. Nothing else seems to be using it, so let's drop it for
now? Would be easy to add back later.
---
 .../python-modules/pywlroots/default.nix      | 67 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pywlroots/default.nix

diff --git a/pkgs/development/python-modules/pywlroots/default.nix b/pkgs/development/python-modules/pywlroots/default.nix
deleted file mode 100644
index 51e7f71a14d9..000000000000
--- a/pkgs/development/python-modules/pywlroots/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  python,
-  cffi,
-  pkg-config,
-  libxkbcommon,
-  libinput,
-  pixman,
-  udev,
-  wlroots,
-  wayland,
-  pywayland,
-  xkbcommon,
-  pytestCheckHook,
-  qtile,
-}:
-
-buildPythonPackage rec {
-  pname = "pywlroots";
-  version = "0.17.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-cssr4UBIwMvInM8bV4YwE6mXf9USSMMAzMcgAefEPbs=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  propagatedNativeBuildInputs = [ cffi ];
-  buildInputs = [
-    libinput
-    libxkbcommon
-    pixman
-    udev
-    wayland
-    wlroots
-  ];
-  propagatedBuildInputs = [
-    cffi
-    pywayland
-    xkbcommon
-  ];
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  postBuild = ''
-    ${python.pythonOnBuildForHost.interpreter} wlroots/ffi_build.py
-  '';
-
-  pythonImportsCheck = [ "wlroots" ];
-
-  passthru.tests = {
-    inherit qtile;
-  };
-
-  meta = {
-    homepage = "https://github.com/flacjacket/pywlroots";
-    description = "Python bindings to wlroots using cffi";
-    license = lib.licenses.ncsa;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      chvp
-      doronbehar
-    ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7d8a1c819270..812e54c77375 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -453,6 +453,7 @@ mapAliases {
   PyVirtualDisplay = throw "'PyVirtualDisplay' has been renamed to/replaced by 'pyvirtualdisplay'"; # Converted to throw 2025-10-29
   pyvoro = throw "pyvoro has been removed because it is unmaintained upstream and has been marked as broken since 2023."; # Added 2025-10-11
   pywal = pywal16; # added 2026-02-01
+  pywlroots = throw "pywlroots has been removed because it was no longer used by anything"; # added 2026-02-25
   qds_sdk = throw "'qds_sdk' has been renamed to/replaced by 'qds-sdk'"; # Converted to throw 2025-10-29
   qiskit-ibmq-provider = throw "qiskit-imbq-provider has been removed, since it was deprecated upstream"; # added 2025-09-13
   qiskit-ignis = throw "qiskit-ignis has been removed, since it was deprecated upstream"; # added 2025-09-13
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d9569b21b91..690bb40c258a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16061,8 +16061,6 @@ self: super: with self; {
 
   pywizlight = callPackage ../development/python-modules/pywizlight { };
 
-  pywlroots = callPackage ../development/python-modules/pywlroots { wlroots = pkgs.wlroots_0_17; };
-
   pywmspro = callPackage ../development/python-modules/pywmspro { };
 
   pyworld = callPackage ../development/python-modules/pyworld { };
