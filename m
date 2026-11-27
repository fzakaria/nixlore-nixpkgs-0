From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxml2Python: drop
Date: Fri, 27 Nov 2026 06:08:14 +0000
Message-ID: <593983.patch.8b76bd174e6f@nixpkgs.nixlore.dev>
In-Reply-To: <593983@nixpkgs.nixlore.dev>
References: <593983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593983/commits/8b76bd174e6f0d60f22f33d338c7a5e8156f4eee
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxml2Python/package.nix     | 28 -------------------
 pkgs/by-name/oc/ocrodjvu/package.nix          |  2 --
 .../sy/system-config-printer/package.nix      |  6 +---
 pkgs/pkgs-lib/formats/xml/default.nix         |  4 +--
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 4 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/li/libxml2Python/package.nix

diff --git a/pkgs/by-name/li/libxml2Python/package.nix b/pkgs/by-name/li/libxml2Python/package.nix
deleted file mode 100644
index 1ed58b9c36d5..000000000000
--- a/pkgs/by-name/li/libxml2Python/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  buildEnv,
-  libxml2,
-  python3,
-}:
-let
-  pythonLibxml2 = python3.pkgs.libxml2;
-in
-buildEnv {
-  # slightly hacky
-  name = "libxml2+py-${libxml2.version}";
-  paths = with pythonLibxml2; [
-    dev
-    bin
-    py
-  ];
-  # Avoid update.nix/tests conflicts with libxml2.
-  passthru = removeAttrs pythonLibxml2.passthru [
-    "updateScript"
-    "tests"
-  ];
-  # the hook to find catalogs is hidden by buildEnv
-  postBuild = ''
-    mkdir "$out/nix-support"
-    cp '${pythonLibxml2.dev}/nix-support/propagated-build-inputs' "$out/nix-support/"
-  '';
-  meta.license = pythonLibxml2.meta.license;
-}
diff --git a/pkgs/by-name/oc/ocrodjvu/package.nix b/pkgs/by-name/oc/ocrodjvu/package.nix
index 0cd64e3416aa..130dd1e4c62a 100644
--- a/pkgs/by-name/oc/ocrodjvu/package.nix
+++ b/pkgs/by-name/oc/ocrodjvu/package.nix
@@ -7,7 +7,6 @@
   docbook-xsl-ns,
   glibcLocales,
   libxml2,
-  libxml2Python,
   libxslt,
   pkg-config,
   tesseract5,
@@ -61,7 +60,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     djvulibre
     glibcLocales
     libxml2
-    libxml2Python
     tesseract5
   ];
 
diff --git a/pkgs/by-name/sy/system-config-printer/package.nix b/pkgs/by-name/sy/system-config-printer/package.nix
index 529ee7f68aaf..a88673504faf 100644
--- a/pkgs/by-name/sy/system-config-printer/package.nix
+++ b/pkgs/by-name/sy/system-config-printer/package.nix
@@ -9,7 +9,7 @@
   wrapGAppsHook3,
   docbook_xml_dtd_412,
   docbook_xsl,
-  libxml2Python,
+  libxml2,
   desktop-file-utils,
   libusb1,
   cups,
@@ -30,10 +30,6 @@
   fetchpatch,
 }:
 
-let
-  libxml2 = libxml2Python;
-in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "system-config-printer";
   version = "1.5.18";
diff --git a/pkgs/pkgs-lib/formats/xml/default.nix b/pkgs/pkgs-lib/formats/xml/default.nix
index 91a5f6ed63a1..d8c7dc35d023 100644
--- a/pkgs/pkgs-lib/formats/xml/default.nix
+++ b/pkgs/pkgs-lib/formats/xml/default.nix
@@ -25,14 +25,14 @@
           pkgs.callPackage (
             {
               runCommand,
-              libxml2Python,
+              libxml2,
               python3Packages,
             }:
             runCommand name
               {
                 nativeBuildInputs = [
                   python3Packages.xmltodict
-                  libxml2Python
+                  libxml2
                 ];
                 inherit value;
                 pythonGen = pkgs.writeText "pythonGen" ''
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 47818725c470..9070349becaf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1583,6 +1583,7 @@ mapAliases {
   libXft = libxft; # Added 2026-02-06
   libXi = libxi; # Added 2026-02-06
   libXinerama = libxinerama; # Added 2026-02-06
+  libxml2Python = throw "'libxml2Python' has been removed; use 'python3Packages.libxml2' (for Python bindings) or 'libxml2' instead"; # Added 2026-11-27
   libXmu = libxmu; # Added 2026-02-06
   libXp = libxp; # Added 2026-02-06
   libXpm = libxpm; # Added 2026-02-06
