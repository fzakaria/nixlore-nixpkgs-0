From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libpng12: migrate to pkgs/by-name
Date: Fri, 16 Jan 2026 15:17:52 +0000
Message-ID: <480725.patch.a310cb20e2a2@nixpkgs.nixlore.dev>
In-Reply-To: <480725@nixpkgs.nixlore.dev>
References: <480725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480725/commits/a310cb20e2a2a399eb639b4d79ea80230eaa44c2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves libpng12 to the by-name directory layout:

  pkgs/by-name/li/libpng/12.nix → pkgs/by-name/li/libpng12/package.nix

The file is renamed to package.nix to follow by-name conventions, and the
fixed-output hash is updated to the modern `hash =` form.

The old libpng12 entry in all-packages.nix is removed, since by-name
packages are now auto-discovered.
---
 pkgs/by-name/li/libpng/12.nix        | 54 ----------------------------
 pkgs/by-name/li/libpng12/package.nix | 54 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 54 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/by-name/li/libpng/12.nix
 create mode 100644 pkgs/by-name/li/libpng12/package.nix

diff --git a/pkgs/by-name/li/libpng/12.nix b/pkgs/by-name/li/libpng/12.nix
deleted file mode 100644
index 3ab92139ab9e..000000000000
--- a/pkgs/by-name/li/libpng/12.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  zlib,
-  testers,
-}:
-
-assert stdenv.hostPlatform == stdenv.buildPlatform -> zlib != null;
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libpng";
-  version = "1.2.59";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/libpng/libpng-${finalAttrs.version}.tar.xz";
-    sha256 = "1izw9ybm27llk8531w6h4jp4rk2rxy2s9vil16nwik5dp0amyqxl";
-  };
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace pngconf.h --replace-fail '<fp.h>' '<math.h>'
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ];
-
-  propagatedBuildInputs = [ zlib ];
-
-  configureFlags = [ "--enable-static" ];
-
-  postInstall = ''mv "$out/bin" "$dev/bin"'';
-
-  passthru = {
-    inherit zlib;
-
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description = "Official reference implementation for the PNG file format";
-    homepage = "http://www.libpng.org/pub/png/libpng.html";
-    license = lib.licenses.libpng;
-    maintainers = [ ];
-    branch = "1.2";
-    pkgConfigModules = [
-      "libpng"
-      "libpng12"
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/li/libpng12/package.nix b/pkgs/by-name/li/libpng12/package.nix
new file mode 100644
index 000000000000..62ffbf0cbdcb
--- /dev/null
+++ b/pkgs/by-name/li/libpng12/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  zlib,
+  testers,
+}:
+
+assert stdenv.hostPlatform == stdenv.buildPlatform -> zlib != null;
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libpng";
+  version = "1.2.59";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/libpng/libpng-${finalAttrs.version}.tar.xz";
+    hash = "sha256-tGNfFbitzMitCTTupIXvWcxMriTQ8DAKmpQeUZdP/Mc=";
+  };
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace pngconf.h --replace-fail '<fp.h>' '<math.h>'
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  propagatedBuildInputs = [ zlib ];
+
+  configureFlags = [ "--enable-static" ];
+
+  postInstall = ''mv "$out/bin" "$dev/bin"'';
+
+  passthru = {
+    inherit zlib;
+
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Official reference implementation for the PNG file format";
+    homepage = "http://www.libpng.org/pub/png/libpng.html";
+    license = lib.licenses.libpng;
+    maintainers = [ ];
+    branch = "1.2";
+    pkgConfigModules = [
+      "libpng"
+      "libpng12"
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b7faaff7894..6ee1eb2c3301 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7151,8 +7151,6 @@ with pkgs;
   libpeas = callPackage ../development/libraries/libpeas { };
   libpeas2 = callPackage ../development/libraries/libpeas/2.x.nix { };
 
-  libpng12 = callPackage ../development/libraries/libpng/12.nix { };
-
   inherit
     (callPackages ../development/libraries/prometheus-client-c {
       stdenv = gccStdenv; # Required for darwin
