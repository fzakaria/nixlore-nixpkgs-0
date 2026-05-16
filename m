From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kmscon: 9.3.5 -> 10.0.0
Date: Sat, 16 May 2026 02:07:45 +0000
Message-ID: <520693.patch.e1632511d080@nixpkgs.nixlore.dev>
In-Reply-To: <520693@nixpkgs.nixlore.dev>
References: <520693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520693/commits/e1632511d080aa84b8fc2c8fbd1f2cc271e297a9
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmscon/package.nix   | 21 ++++++++++++++++-----
 pkgs/by-name/km/kmscon/sandbox.patch | 13 -------------
 2 files changed, 16 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/by-name/km/kmscon/sandbox.patch

diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index bcecb5c8b5eb..1d174f44f078 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -16,8 +16,11 @@
   pkg-config,
   docbook_xsl,
   docbook_xml_dtd_42,
+  python3,
+  ncurses,
   libxslt,
   libgbm,
+  seatd,
   ninja,
   check,
   bash,
@@ -29,13 +32,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kmscon";
-  version = "9.3.5";
+  version = "10.0.0";
 
   src = fetchFromGitHub {
     owner = "kmscon";
     repo = "kmscon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QBN1rSDmwVg7cgljhe6kVIg/xLoolmOPqS8JXZuQiXs=";
+    hash = "sha256-M3830e1GzzLT2fhheWwNRkURzYkHv4k8uEMoCqKkjJY=";
   };
 
   strictDeps = true;
@@ -57,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     pango
     systemdLibs
     libgbm
+    seatd
     check
     # Needed for autoPatchShebangs when strictDeps = true
     bash
@@ -69,6 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     libxslt # xsltproc
     docbook_xml_dtd_42
+    python3
+    ncurses
   ];
 
   outputs = [
@@ -76,9 +82,14 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
-  patches = [
-    ./sandbox.patch # Generate system units where they should be (nix store) instead of /etc/systemd/system
-  ];
+  env = {
+    PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
+    DESTDIR = "/";
+  };
+
+  postPatch = ''
+    patchShebangs scripts/terminfo
+  '';
 
   postFixup = ''
     substituteInPlace $out/bin/kmscon \
diff --git a/pkgs/by-name/km/kmscon/sandbox.patch b/pkgs/by-name/km/kmscon/sandbox.patch
deleted file mode 100644
index 9f896b761143..000000000000
--- a/pkgs/by-name/km/kmscon/sandbox.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/meson.build b/meson.build
-index de29a32..e731bbd 100644
---- a/meson.build
-+++ b/meson.build
-@@ -39,7 +39,7 @@ mandir = get_option('mandir')
- moduledir = get_option('libdir') / meson.project_name()
- 
- systemd_deps = dependency('systemd', required: false)
--systemdsystemunitdir = systemd_deps.get_variable('systemdsystemunitdir', default_value: 'lib/systemd/system')
-+systemdsystemunitdir = get_option('libdir') / 'systemd' / 'system'
- 
- #
- # Required dependencies
