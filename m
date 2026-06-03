From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] medfile: migrate to by-name
Date: Wed, 03 Jun 2026 23:44:00 +0000
Message-ID: <527785.patch.2dc28df67d5b@nixpkgs.nixlore.dev>
In-Reply-To: <527785@nixpkgs.nixlore.dev>
References: <527785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527785/commits/2dc28df67d5b096895458e0ea5457d060e581728
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/medfile/package.nix           | 59 +++++++++++++++++++
 .../development/libraries/medfile/default.nix | 59 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 59 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/me/medfile/package.nix
 delete mode 100644 pkgs/development/libraries/medfile/default.nix

diff --git a/pkgs/by-name/me/medfile/package.nix b/pkgs/by-name/me/medfile/package.nix
new file mode 100644
index 000000000000..a817b94053e8
--- /dev/null
+++ b/pkgs/by-name/me/medfile/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  hdf5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "medfile";
+  version = "6.0.1";
+
+  src = fetchurl {
+    url = "https://files.salome-platform.org/Salome/medfile/med-${finalAttrs.version}.tar.gz";
+    hash = "sha256-+PHtxodLxI2PPk6L4c9zee0xhybYq8aAToXoIVVbH6g=";
+
+    # salome uses tiger-protect-waf (https://faq.o2switch.fr/cpanel/o2switch/tiger-protect-waf/),
+    # which blocks Nixpkgs's custom UA, 403 otherwise
+    # OpenSUSE does the same: https://github.com/bmwiedemann/openSUSE/blob/08303e6e850f0de37bfabbd184dae73009f3038b/packages/m/med-tools/med-tools.spec#L32
+    curlOptsList = [
+      "--user-agent"
+      "MozillaFirefox (really Nixpkgs, see https://github.com/NixOS/nixpkgs/pull/474599)"
+    ];
+  };
+
+  outputs = [
+    "out"
+    "doc"
+    "dev"
+  ];
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Some medfile test files #define _a, which
+    # breaks system header files that use _a as a function parameter
+    substituteInPlace tests/c/*.c \
+      --replace-warn "_a" "_A" \
+      --replace-warn "_b" "_B"
+    # Fix compiler errors in test files
+    substituteInPlace tests/c/*.c \
+      --replace-warn "med_Bool" "med_bool" \
+      --replace-warn "med_Axis_type" "med_axis_type" \
+      --replace-warn "med_Access_mode" "med_access_mode"
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ (hdf5.override { apiVersion = "v110"; }) ];
+
+  checkPhase = "make test";
+
+  postInstall = "rm -r $out/bin/testc";
+
+  meta = {
+    description = "Library to read and write MED files";
+    homepage = "https://salome-platform.org/";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = lib.licenses.lgpl3Plus;
+  };
+})
diff --git a/pkgs/development/libraries/medfile/default.nix b/pkgs/development/libraries/medfile/default.nix
deleted file mode 100644
index a817b94053e8..000000000000
--- a/pkgs/development/libraries/medfile/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  hdf5,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "medfile";
-  version = "6.0.1";
-
-  src = fetchurl {
-    url = "https://files.salome-platform.org/Salome/medfile/med-${finalAttrs.version}.tar.gz";
-    hash = "sha256-+PHtxodLxI2PPk6L4c9zee0xhybYq8aAToXoIVVbH6g=";
-
-    # salome uses tiger-protect-waf (https://faq.o2switch.fr/cpanel/o2switch/tiger-protect-waf/),
-    # which blocks Nixpkgs's custom UA, 403 otherwise
-    # OpenSUSE does the same: https://github.com/bmwiedemann/openSUSE/blob/08303e6e850f0de37bfabbd184dae73009f3038b/packages/m/med-tools/med-tools.spec#L32
-    curlOptsList = [
-      "--user-agent"
-      "MozillaFirefox (really Nixpkgs, see https://github.com/NixOS/nixpkgs/pull/474599)"
-    ];
-  };
-
-  outputs = [
-    "out"
-    "doc"
-    "dev"
-  ];
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Some medfile test files #define _a, which
-    # breaks system header files that use _a as a function parameter
-    substituteInPlace tests/c/*.c \
-      --replace-warn "_a" "_A" \
-      --replace-warn "_b" "_B"
-    # Fix compiler errors in test files
-    substituteInPlace tests/c/*.c \
-      --replace-warn "med_Bool" "med_bool" \
-      --replace-warn "med_Axis_type" "med_axis_type" \
-      --replace-warn "med_Access_mode" "med_access_mode"
-  '';
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ (hdf5.override { apiVersion = "v110"; }) ];
-
-  checkPhase = "make test";
-
-  postInstall = "rm -r $out/bin/testc";
-
-  meta = {
-    description = "Library to read and write MED files";
-    homepage = "https://salome-platform.org/";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    license = lib.licenses.lgpl3Plus;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e3b67d5c661..5c4b7d089f18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2571,8 +2571,6 @@ with pkgs;
     inherit (python3Packages) ansi2html;
   };
 
-  medfile = callPackage ../development/libraries/medfile { };
-
   mhonarc = perlPackages.MHonArc;
 
   nanoemoji = with python3Packages; toPythonApplication nanoemoji;
