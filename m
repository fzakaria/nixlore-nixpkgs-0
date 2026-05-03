From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pysdl3: allow update script to update docfiles
Date: Sun, 03 May 2026 23:27:46 +0000
Message-ID: <516273.patch.22b415aa80f5@nixpkgs.nixlore.dev>
In-Reply-To: <516273@nixpkgs.nixlore.dev>
References: <516273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273/commits/22b415aa80f5755e82e6950064e2564c50146ebc
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script only supports one version/hash per file/invocation.
Since the doc versions are the same, updating the package or any one of
the docs if they were in the same file would prevent any of the others
for being updated.
So, they were split into other files.

They are wrapped into derivations (which are never built) since the
update script looks for `name` and `version` on the base derivation,
alongside `src.url` and `src.hash`, and therefore doesn't support updating
a bare fetchurl (since it doesn't technically have a version).
---
 .../python-modules/pysdl3/default.nix         | 34 +++++++++++--------
 .../python-modules/pysdl3/docfiles/darwin.nix | 12 +++++++
 .../python-modules/pysdl3/docfiles/linux.nix  | 12 +++++++
 .../pysdl3/docfiles/windows.nix               | 12 +++++++
 4 files changed, 55 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/development/python-modules/pysdl3/docfiles/darwin.nix
 create mode 100644 pkgs/development/python-modules/pysdl3/docfiles/linux.nix
 create mode 100644 pkgs/development/python-modules/pysdl3/docfiles/windows.nix

diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
index c9803688f8ae..d9b6a1b2f5b5 100644
--- a/pkgs/development/python-modules/pysdl3/default.nix
+++ b/pkgs/development/python-modules/pysdl3/default.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchurl,
+  callPackage,
   fetchFromGitHub,
   python,
   buildPythonPackage,
@@ -15,19 +15,26 @@
   sdl3-ttf,
   sdl3-image,
 }:
-
 let
-  dochash =
-    if stdenv.hostPlatform.isLinux then
-      "sha256-ldx6r0KKNl1mkohTkaEG4rawf4VjHeJvNUdPkmrAkYA="
-    else if stdenv.hostPlatform.isDarwin then
-      "sha256-ga0ebb9zIPI5+Qza8APs0kbCxUIxqCmXRO/R8uWASOg="
-    else if stdenv.hostPlatform.isWindows then
-      "sha256-bBwETA9/ph0zXVNad9zMkQvfq1MmFJ08tCV+mUPwlXQ="
-    else
-      throw "PySDL3 does not support ${stdenv.hostPlatform.uname.system}";
   lib_ext = stdenv.hostPlatform.extensions.sharedLibrary;
   version = "0.9.11b1";
+
+  # Arranging these as normal derivations allows the updater to function while still allowing easy access to the fod via the `src` attribute.
+  # They are placed in separate files since the update script will replace all instances of the old version string
+  # in the file where the derivation is defined, and can only do one hash per version update.
+  # They must be derivations with `version`, `pname`, and `src` since `gitUpdater` will error out if they do not have a `name`,
+  # and will only update the `src` attribute's `hash` (and any other instances of the hash).
+  docfiles = {
+    Linux = callPackage ./docfiles/linux.nix { };
+    Darwin = callPackage ./docfiles/darwin.nix { };
+    Windows = callPackage ./docfiles/windows.nix { };
+  };
+
+  docfile =
+    let
+      uname-system = stdenv.hostPlatform.uname.system;
+    in
+    docfiles.${uname-system}.src or (throw "PySDL3 does not support ${uname-system}");
 in
 buildPythonPackage {
   pname = "pysdl3";
@@ -43,10 +50,7 @@ buildPythonPackage {
     hash = "sha256-fATBYZ4DYpOYYr09SwfODaWqEwQtig0smqI2Pjnv9uo=";
   };
 
-  docfile = fetchurl {
-    url = "https://github.com/Aermoss/PySDL3/releases/download/v${version}/${stdenv.hostPlatform.uname.system}-Docs.py";
-    hash = dochash;
-  };
+  passthru = { inherit docfile docfiles; };
 
   postUnpack = ''
     cp ${docfile} source/sdl3/__doc__.py
diff --git a/pkgs/development/python-modules/pysdl3/docfiles/darwin.nix b/pkgs/development/python-modules/pysdl3/docfiles/darwin.nix
new file mode 100644
index 000000000000..00233a6210e3
--- /dev/null
+++ b/pkgs/development/python-modules/pysdl3/docfiles/darwin.nix
@@ -0,0 +1,12 @@
+{ stdenv, fetchurl }:
+let
+  version = "0.9.11b0";
+in
+stdenv.mkDerivation {
+  pname = "Darwin-Docs.py";
+  inherit version;
+  src = fetchurl {
+    url = "https://github.com/Aermoss/PySDL3/releases/download/v${version}/Darwin-Docs.py";
+    hash = "sha256-ga0ebb9zIPI5+Qza8APs0kbCxUIxqCmXRO/R8uWASOg=";
+  };
+}
diff --git a/pkgs/development/python-modules/pysdl3/docfiles/linux.nix b/pkgs/development/python-modules/pysdl3/docfiles/linux.nix
new file mode 100644
index 000000000000..ef2ea4af422b
--- /dev/null
+++ b/pkgs/development/python-modules/pysdl3/docfiles/linux.nix
@@ -0,0 +1,12 @@
+{ stdenv, fetchurl }:
+let
+  version = "0.9.11b0";
+in
+stdenv.mkDerivation {
+  pname = "Linux-Docs.py";
+  inherit version;
+  src = fetchurl {
+    url = "https://github.com/Aermoss/PySDL3/releases/download/v${version}/Linux-Docs.py";
+    hash = "sha256-ldx6r0KKNl1mkohTkaEG4rawf4VjHeJvNUdPkmrAkYA=";
+  };
+}
diff --git a/pkgs/development/python-modules/pysdl3/docfiles/windows.nix b/pkgs/development/python-modules/pysdl3/docfiles/windows.nix
new file mode 100644
index 000000000000..f78ab7ca44a5
--- /dev/null
+++ b/pkgs/development/python-modules/pysdl3/docfiles/windows.nix
@@ -0,0 +1,12 @@
+{ stdenv, fetchurl }:
+let
+  version = "0.9.11b0";
+in
+stdenv.mkDerivation {
+  pname = "Windows-Docs.py";
+  inherit version;
+  src = fetchurl {
+    url = "https://github.com/Aermoss/PySDL3/releases/download/v${version}/Windows-Docs.py";
+    hash = "sha256-bBwETA9/ph0zXVNad9zMkQvfq1MmFJ08tCV+mUPwlXQ=";
+  };
+}
