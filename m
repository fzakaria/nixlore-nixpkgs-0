From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/51] radcli: 1.5.2 -> 2.0.2, modernize
Date: Mon, 07 Dec 2026 22:58:03 +0000
Message-ID: <598990.patch.7aedc8df2f80@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/7aedc8df2f806510ab6b9468b65234aac997ea06
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radcli/package.nix | 40 +++++++++++++++++++-----------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ra/radcli/package.nix b/pkgs/by-name/ra/radcli/package.nix
index c76513b4171d..923d082a8a33 100644
--- a/pkgs/by-name/ra/radcli/package.nix
+++ b/pkgs/by-name/ra/radcli/package.nix
@@ -1,42 +1,54 @@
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
-  nettle,
+  nettle_4,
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
-    nettle
+    nettle_4
+  ];
+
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
   ];
 
   meta = {
