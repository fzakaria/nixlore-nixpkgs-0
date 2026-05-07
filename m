From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] aqbanking: migrate to by-name
Date: Thu, 07 May 2026 15:13:28 +0000
Message-ID: <517721.patch.ef46a944b8c8@nixpkgs.nixlore.dev>
In-Reply-To: <517721@nixpkgs.nixlore.dev>
References: <517721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517721/commits/ef46a944b8c85fb346c2284fe1d6ed77469a4393
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aq/aqbanking/package.nix         | 59 ++++++++++++++++++
 .../libraries/aqbanking/default.nix           | 61 -------------------
 .../libraries/aqbanking/sources.nix           |  8 ---
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 59 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/aq/aqbanking/package.nix
 delete mode 100644 pkgs/development/libraries/aqbanking/default.nix
 delete mode 100644 pkgs/development/libraries/aqbanking/sources.nix

diff --git a/pkgs/by-name/aq/aqbanking/package.nix b/pkgs/by-name/aq/aqbanking/package.nix
new file mode 100644
index 000000000000..0c1c37f978df
--- /dev/null
+++ b/pkgs/by-name/aq/aqbanking/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gmp,
+  gwenhywfar,
+  libtool,
+  libxml2,
+  libxslt,
+  pkg-config,
+  gettext,
+  xmlsec,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "aqbanking";
+  version = "6.9.1";
+  releaseId = "652";
+
+  src = fetchurl {
+    url = "https://www.aquamaniac.de/rdm/attachments/download/${releaseId}/aqbanking-${version}.tar.gz";
+    hash = "sha256-/JSivr+7T8JrmNyTyPo2qAJimM15lfeYIcSA2zVYf2s=";
+  };
+
+  # Set the include dir explicitly, this fixes a build error when building
+  # kmymoney because otherwise the includedir is overwritten by gwenhywfar's
+  # cmake file
+  postPatch = ''
+    sed -i '/^set_and_check(AQBANKING_INCLUDE_DIRS "@aqbanking_headerdir@")/i set_and_check(includedir "@includedir@")' aqbanking-config.cmake.in
+    sed -i -e '/^aqbanking_plugindir=/ {
+      c aqbanking_plugindir="\''${libdir}/gwenhywfar/plugins"
+    }' configure
+  '';
+
+  buildInputs = [
+    gmp
+    gwenhywfar
+    libtool
+    libxml2
+    libxslt
+    xmlsec
+    zlib
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+  ];
+
+  meta = {
+    description = "Interface to banking tasks, file formats and country information";
+    homepage = "https://www.aquamaniac.de/rdm/";
+    hydraPlatforms = [ ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/aqbanking/default.nix b/pkgs/development/libraries/aqbanking/default.nix
deleted file mode 100644
index 8d476c108a34..000000000000
--- a/pkgs/development/libraries/aqbanking/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gmp,
-  gwenhywfar,
-  libtool,
-  libxml2,
-  libxslt,
-  pkg-config,
-  gettext,
-  xmlsec,
-  zlib,
-}:
-
-let
-  inherit ((import ./sources.nix).aqbanking) hash releaseId version;
-in
-stdenv.mkDerivation rec {
-  pname = "aqbanking";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://www.aquamaniac.de/rdm/attachments/download/${releaseId}/aqbanking-${version}.tar.gz";
-    inherit hash;
-  };
-
-  # Set the include dir explicitly, this fixes a build error when building
-  # kmymoney because otherwise the includedir is overwritten by gwenhywfar's
-  # cmake file
-  postPatch = ''
-    sed -i '/^set_and_check(AQBANKING_INCLUDE_DIRS "@aqbanking_headerdir@")/i set_and_check(includedir "@includedir@")' aqbanking-config.cmake.in
-    sed -i -e '/^aqbanking_plugindir=/ {
-      c aqbanking_plugindir="\''${libdir}/gwenhywfar/plugins"
-    }' configure
-  '';
-
-  buildInputs = [
-    gmp
-    gwenhywfar
-    libtool
-    libxml2
-    libxslt
-    xmlsec
-    zlib
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-  ];
-
-  meta = {
-    description = "Interface to banking tasks, file formats and country information";
-    homepage = "https://www.aquamaniac.de/rdm/";
-    hydraPlatforms = [ ];
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/aqbanking/sources.nix b/pkgs/development/libraries/aqbanking/sources.nix
deleted file mode 100644
index 8e2538c75fe3..000000000000
--- a/pkgs/development/libraries/aqbanking/sources.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{
-  # https://www.aquamaniac.de/rdm/projects/aqbanking/files
-  aqbanking = {
-    version = "6.9.1";
-    hash = "sha256-/JSivr+7T8JrmNyTyPo2qAJimM15lfeYIcSA2zVYf2s=";
-    releaseId = "652";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1070aabfb73..0ddce6dc2917 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5965,8 +5965,6 @@ with pkgs;
   # Not moved to aliases while we decide if we should split the package again.
   at-spi2-atk = at-spi2-core;
 
-  aqbanking = callPackage ../development/libraries/aqbanking { };
-
   aws-spend-summary = haskellPackages.aws-spend-summary.bin;
 
   inherit (callPackages ../development/libraries/bashup-events { }) bashup-events32 bashup-events44;
