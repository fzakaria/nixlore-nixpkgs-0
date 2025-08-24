From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_08/11]_simple-scan:_46.0_=E2=86=92_48.1?=
Date: Sun, 24 Aug 2025 15:39:31 +0000
Message-ID: <436507.patch.503e392247e5@nixpkgs.nixlore.dev>
In-Reply-To: <436507@nixpkgs.nixlore.dev>
References: <436507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436507/commits/503e392247e5e59262b4a456ea14cd5ec4800d3f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/simple-scan/-/compare/46.0...48.1

Switch to fetchFromGitLab due to https://gitlab.gnome.org/GNOME/simple-scan/-/issues/488
---
 pkgs/by-name/si/simple-scan/package.nix | 36 +++++++++----------------
 1 file changed, 12 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/si/simple-scan/package.nix b/pkgs/by-name/si/simple-scan/package.nix
index 05d550d7d1f6..da3d143821fd 100644
--- a/pkgs/by-name/si/simple-scan/package.nix
+++ b/pkgs/by-name/si/simple-scan/package.nix
@@ -1,14 +1,12 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchpatch,
+  fetchFromGitLab,
   meson,
   ninja,
   pkg-config,
   gettext,
   itstool,
-  python3,
   wrapGAppsHook4,
   cairo,
   gdk-pixbuf,
@@ -22,35 +20,28 @@
   libxml2,
   sane-backends,
   vala,
-  gnome,
+  gitUpdater,
   gobject-introspection,
 }:
 
 stdenv.mkDerivation rec {
   pname = "simple-scan";
-  version = "46.0";
+  version = "48.1";
 
-  src = fetchurl {
-    url = "mirror://gnome/sources/simple-scan/${lib.versions.major version}/simple-scan-${version}.tar.xz";
-    hash = "sha256-wW5lkBQv5WO+UUMSKzu7U/awCn2p2VL2HEf6Jve08Kk=";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "simple-scan";
+    tag = version;
+    hash = "sha256-Y+uVAW0jpXJgadP6CjG8zeLgikFY2Pm0z4TZoyYK4+g=";
   };
 
-  patches = [
-    # simple-scan: Use RDNN app ID
-    # https://gitlab.gnome.org/GNOME/simple-scan/-/issues/390
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/simple-scan/-/commit/c09a6def153e52494072a36233c7e7b3307b67bf.patch";
-      hash = "sha256-deyssrsVwPAfT5ru6c0LFwR2pEFnZ0v8wMqoi96tw8s=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     ninja
     gettext
     itstool
     pkg-config
-    python3
     wrapGAppsHook4
     libxml2
     gobject-introspection # For setup hook
@@ -70,15 +61,12 @@ stdenv.mkDerivation rec {
     sane-backends
   ];
 
-  postPatch = ''
-    patchShebangs data/meson_compile_gschema.py
-  '';
-
   doCheck = true;
 
   passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "simple-scan";
+    updateScript = gitUpdater {
+      # Ignore tags like 48.1-2, which actually does not introduce any changes.
+      ignoredVersions = "-";
     };
   };
 
