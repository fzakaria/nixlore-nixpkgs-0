From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.file-magic: rename from magic
Date: Wed, 25 Nov 2026 22:58:09 +0000
Message-ID: <593329.patch.7407c698578e@nixpkgs.nixlore.dev>
In-Reply-To: <593329@nixpkgs.nixlore.dev>
References: <593329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593329/commits/7407c698578ea51bfb286fa4d82301b598c32d50
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copyparty/package.nix         |  2 +-
 pkgs/by-name/de/debian-devscripts/package.nix |  2 +-
 pkgs/by-name/fd/fdroidserver/package.nix      |  2 +-
 .../python-modules/file-magic/default.nix     | 32 +++++++++++++++++++
 .../python-modules/magic/default.nix          | 28 ----------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +--
 7 files changed, 38 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/python-modules/file-magic/default.nix
 delete mode 100644 pkgs/development/python-modules/magic/default.nix

diff --git a/pkgs/by-name/co/copyparty/package.nix b/pkgs/by-name/co/copyparty/package.nix
index 30b72f1cbdc6..80e759ce4cc5 100644
--- a/pkgs/by-name/co/copyparty/package.nix
+++ b/pkgs/by-name/co/copyparty/package.nix
@@ -105,7 +105,7 @@ python3Packages.buildPythonApplication rec {
     ++ lib.optional withBasicAudioMetadata mutagen
     ++ lib.optional withHashedPasswords argon2-cffi
     ++ lib.optional withZeroMQ pyzmq
-    ++ lib.optional withMagic magic
+    ++ lib.optional withMagic file-magic
     ++ (extraPythonPackages python3Packages);
 
   makeWrapperArgs = [
diff --git a/pkgs/by-name/de/debian-devscripts/package.nix b/pkgs/by-name/de/debian-devscripts/package.nix
index 62971a600963..3661bf6ceb1d 100644
--- a/pkgs/by-name/de/debian-devscripts/package.nix
+++ b/pkgs/by-name/de/debian-devscripts/package.nix
@@ -104,8 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]);
 
   pythonPath = with python3Packages; [
+    file-magic
     junit-xml
-    magic
     python-apt
     python-debian
     requests
diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
index f2186b511a3a..8c79971944d8 100644
--- a/pkgs/by-name/fd/fdroidserver/package.nix
+++ b/pkgs/by-name/fd/fdroidserver/package.nix
@@ -70,8 +70,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       androguard
       asn1crypto
       defusedxml
+      file-magic
       gitpython
-      magic
       oscrypto
       paramiko
       pillow
diff --git a/pkgs/development/python-modules/file-magic/default.nix b/pkgs/development/python-modules/file-magic/default.nix
new file mode 100644
index 000000000000..b4814a01131f
--- /dev/null
+++ b/pkgs/development/python-modules/file-magic/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  pkgs,
+}:
+
+buildPythonPackage {
+  pname = "file-magic";
+  format = "setuptools";
+  inherit (pkgs.file) version src;
+
+  patchPhase = ''
+    substituteInPlace python/magic.py --replace "find_library('magic')" "'${pkgs.file}/lib/libmagic${stdenv.hostPlatform.extensions.sharedLibrary}'"
+  '';
+
+  buildInputs = [ pkgs.file ];
+
+  preConfigure = "cd python";
+
+  # No test suite
+  doCheck = false;
+
+  # Python package version doesn't correspond to file's version
+  dontCheckPythonMetadata = true;
+
+  meta = {
+    description = "Python wrapper around libmagic";
+    homepage = "http://www.darwinsys.com/file/";
+    license = lib.licenses.lgpl2;
+  };
+}
diff --git a/pkgs/development/python-modules/magic/default.nix b/pkgs/development/python-modules/magic/default.nix
deleted file mode 100644
index 81c2e2b72e56..000000000000
--- a/pkgs/development/python-modules/magic/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  pkgs,
-}:
-
-buildPythonPackage {
-  format = "setuptools";
-  inherit (pkgs.file) pname version src;
-
-  patchPhase = ''
-    substituteInPlace python/magic.py --replace "find_library('magic')" "'${pkgs.file}/lib/libmagic${stdenv.hostPlatform.extensions.sharedLibrary}'"
-  '';
-
-  buildInputs = [ pkgs.file ];
-
-  preConfigure = "cd python";
-
-  # No test suite
-  doCheck = false;
-
-  meta = {
-    description = "Python wrapper around libmagic";
-    homepage = "http://www.darwinsys.com/file/";
-    license = lib.licenses.lgpl2;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index adec70215159..d1634e5fa905 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -433,6 +433,7 @@ mapAliases {
   m2r = throw "'m2r' has been removed because it was marked broken for a long time."; # Added 2026-05-27
   mac_alias = throw "'mac_alias' has been renamed to/replaced by 'mac-alias'"; # Converted to throw 2025-10-29
   macropy = throw "macropy has been removed as it was broken since 2020"; # added 2025-10-04
+  magic = file-magic; # added 2026-11-25
   Mako = throw "'Mako' has been renamed to/replaced by 'mako'"; # Converted to throw 2025-10-29
   mallard-ducktype = throw "mallard-ducktype has been removed, as it has been unmaintained upstream since 2019 and is broken"; # added 2026-11-07
   Markups = throw "'Markups' has been renamed to/replaced by 'markups'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 694a431febfc..03686b9abcf9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6185,6 +6185,8 @@ self: super: with self; {
 
   fields = callPackage ../development/python-modules/fields { };
 
+  file-magic = callPackage ../development/python-modules/file-magic { };
+
   file-read-backwards = callPackage ../development/python-modules/file-read-backwards { };
 
   filebrowser-safe = callPackage ../development/python-modules/filebrowser-safe { };
@@ -10594,8 +10596,6 @@ self: super: with self; {
 
   maestral = callPackage ../development/python-modules/maestral { };
 
-  magic = callPackage ../development/python-modules/magic { };
-
   magic-filter = callPackage ../development/python-modules/magic-filter { };
 
   magic-wormhole = callPackage ../development/python-modules/magic-wormhole { };
