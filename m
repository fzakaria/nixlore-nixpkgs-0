From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] radcli: 1.5.2 -> 2.0.2, modernize
Date: Tue, 08 Dec 2026 13:35:47 +0000
Message-ID: <599249.patch.c0597403492e@nixpkgs.nixlore.dev>
In-Reply-To: <599249@nixpkgs.nixlore.dev>
References: <599249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599249/commits/c0597403492e7cbcc9b72169208451fb23a9e927
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radcli/package.nix | 36 ++++++++++++++++++++----------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ra/radcli/package.nix b/pkgs/by-name/ra/radcli/package.nix
index c76513b4171d..10cd292933af 100644
--- a/pkgs/by-name/ra/radcli/package.nix
+++ b/pkgs/by-name/ra/radcli/package.nix
@@ -1,44 +1,56 @@
 {
   lib,
   stdenv,
-  autoreconfHook,
-  doxygen,
+  meson,
   fetchFromGitHub,
-  gettext,
   gnutls,
-  libabigail,
   nettle,
   pkg-config,
+  ninja,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "radcli";
-  version = "1.5.2";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "radcli";
     repo = "radcli";
     tag = finalAttrs.version;
-    hash = "sha256-8lumfZXIYeFTjtakj1s+gxoVaDMzoKlQMYgpq4BIc+U=";
+    hash = "sha256-WJ+kURAdAFr8JGIZQIapeRp7emURtx2cQtBQRHUi/cw=";
   };
 
-  postUnpack = ''
-    touch ${finalAttrs.src.name}/config.rpath
+  postPatch = ''
+    patchShebangs tests
   '';
 
   nativeBuildInputs = [
-    autoreconfHook
+    meson
     pkg-config
+    ninja
   ];
 
   buildInputs = [
-    doxygen
-    gettext
     gnutls
-    libabigail
     nettle
   ];
 
+  mesonFlags = [
+    (lib.mesonEnable "docs" false) # ERROR: Program 'doxy2man' not found or not executable
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  doCheck = true;
+
+  disabledTests = [
+    "radcli:request"
+    "radcli:aaa2"
+    "radcli:config-unit"
+    "radcli:request-set-timeout"
+  ];
+
   meta = {
     description = "Simple RADIUS client library";
     homepage = "https://github.com/radcli/radcli";
