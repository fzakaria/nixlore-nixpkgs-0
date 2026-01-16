From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libpng: migrate to pkgs/by-name
Date: Fri, 16 Jan 2026 15:17:51 +0000
Message-ID: <480725.patch.26d0fd4b6855@nixpkgs.nixlore.dev>
In-Reply-To: <480725@nixpkgs.nixlore.dev>
References: <480725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480725/commits/26d0fd4b685539be2be59a93e2bc1f85ab7c73df
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves libpng to the by-name directory layout:

  pkgs/development/libraries/libpng → pkgs/by-name/li/libpng

The package is renamed to package.nix.

The previous Darwin-specific stdenv override (using darwin.bootstrapStdenv
to avoid xcbuild recursion) is preserved by introducing a local stdenv'
binding and using it for mkDerivation. This keeps the bootstrap behavior
identical to the old location.

The old libpng entry in all-packages.nix is removed, since by-name
packages are now auto-discovered.
---
 pkgs/by-name/li/libpng/12.nix                 | 54 +++++++++++++++
 pkgs/by-name/li/libpng/package.nix            | 67 +++++++++++++++++++
 pkgs/development/libraries/libpng/12.nix      | 54 ---------------
 pkgs/development/libraries/libpng/default.nix | 66 ------------------
 pkgs/top-level/all-packages.nix               |  7 --
 5 files changed, 121 insertions(+), 127 deletions(-)
 create mode 100644 pkgs/by-name/li/libpng/12.nix
 create mode 100644 pkgs/by-name/li/libpng/package.nix
 delete mode 100644 pkgs/development/libraries/libpng/12.nix
 delete mode 100644 pkgs/development/libraries/libpng/default.nix

diff --git a/pkgs/by-name/li/libpng/12.nix b/pkgs/by-name/li/libpng/12.nix
new file mode 100644
index 000000000000..3ab92139ab9e
--- /dev/null
+++ b/pkgs/by-name/li/libpng/12.nix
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
+    sha256 = "1izw9ybm27llk8531w6h4jp4rk2rxy2s9vil16nwik5dp0amyqxl";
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
diff --git a/pkgs/by-name/li/libpng/package.nix b/pkgs/by-name/li/libpng/package.nix
new file mode 100644
index 000000000000..ddb7e305a837
--- /dev/null
+++ b/pkgs/by-name/li/libpng/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  zlib,
+  apngSupport ? true,
+  testers,
+  darwin,
+}:
+
+assert zlib != null;
+
+let
+  patchVersion = "1.6.50";
+  patch_src = fetchurl {
+    url = "mirror://sourceforge/libpng-apng/libpng-${patchVersion}-apng.patch.gz";
+    hash = "sha256-aH3cDHyxKKPqWOFZtRKSUlN8J+3gwyqT8R8DEn8MAWU=";
+  };
+  whenPatched = lib.optionalString apngSupport;
+  stdenv' = if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;
+in
+stdenv'.mkDerivation (finalAttrs: {
+  pname = "libpng" + whenPatched "-apng";
+  version = "1.6.53";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/libpng/libpng-${finalAttrs.version}.tar.xz";
+    hash = "sha256-HT+4zMKTLQSqNmPiLvXvSQJENw9OVo14UBZQaHeNmNQ=";
+  };
+  postPatch =
+    whenPatched "gunzip < ${patch_src} | patch -Np1"
+    + lib.optionalString stdenv.hostPlatform.isFreeBSD ''
+
+      sed -i 1i'int feenableexcept(int __mask);' contrib/libtests/pngvalid.c
+    '';
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+  outputBin = "dev";
+
+  propagatedBuildInputs = [ zlib ];
+
+  doCheck = true;
+
+  passthru = {
+    inherit zlib;
+
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description =
+      "Official reference implementation for the PNG file format" + whenPatched " with animation patch";
+    homepage = "http://www.libpng.org/pub/png/libpng.html";
+    changelog = "https://github.com/pnggroup/libpng/blob/v${finalAttrs.version}/CHANGES";
+    license = lib.licenses.libpng2;
+    pkgConfigModules = [
+      "libpng"
+      "libpng16"
+    ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ vcunat ];
+  };
+})
diff --git a/pkgs/development/libraries/libpng/12.nix b/pkgs/development/libraries/libpng/12.nix
deleted file mode 100644
index 3ab92139ab9e..000000000000
--- a/pkgs/development/libraries/libpng/12.nix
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
diff --git a/pkgs/development/libraries/libpng/default.nix b/pkgs/development/libraries/libpng/default.nix
deleted file mode 100644
index c16b6d4a17a2..000000000000
--- a/pkgs/development/libraries/libpng/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  zlib,
-  apngSupport ? true,
-  testers,
-}:
-
-assert zlib != null;
-
-let
-  patchVersion = "1.6.50";
-  patch_src = fetchurl {
-    url = "mirror://sourceforge/libpng-apng/libpng-${patchVersion}-apng.patch.gz";
-    hash = "sha256-aH3cDHyxKKPqWOFZtRKSUlN8J+3gwyqT8R8DEn8MAWU=";
-  };
-  whenPatched = lib.optionalString apngSupport;
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libpng" + whenPatched "-apng";
-  version = "1.6.53";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/libpng/libpng-${finalAttrs.version}.tar.xz";
-    hash = "sha256-HT+4zMKTLQSqNmPiLvXvSQJENw9OVo14UBZQaHeNmNQ=";
-  };
-  postPatch =
-    whenPatched "gunzip < ${patch_src} | patch -Np1"
-    + lib.optionalString stdenv.hostPlatform.isFreeBSD ''
-
-      sed -i 1i'int feenableexcept(int __mask);' contrib/libtests/pngvalid.c
-    '';
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ];
-  outputBin = "dev";
-
-  propagatedBuildInputs = [ zlib ];
-
-  doCheck = true;
-
-  passthru = {
-    inherit zlib;
-
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description =
-      "Official reference implementation for the PNG file format" + whenPatched " with animation patch";
-    homepage = "http://www.libpng.org/pub/png/libpng.html";
-    changelog = "https://github.com/pnggroup/libpng/blob/v${finalAttrs.version}/CHANGES";
-    license = lib.licenses.libpng2;
-    pkgConfigModules = [
-      "libpng"
-      "libpng16"
-    ];
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ vcunat ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33d2fdea20f6..4b7faaff7894 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7151,13 +7151,6 @@ with pkgs;
   libpeas = callPackage ../development/libraries/libpeas { };
   libpeas2 = callPackage ../development/libraries/libpeas/2.x.nix { };
 
-  libpng = callPackage ../development/libraries/libpng {
-    stdenv =
-      # libpng is a dependency of xcbuild. Avoid an infinite recursion by using a bootstrap stdenv
-      # that does not propagate xcrun.
-      if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;
-  };
-
   libpng12 = callPackage ../development/libraries/libpng/12.nix { };
 
   inherit
