From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/51] ocserv: 1.4.1 -> 1.6.1
Date: Mon, 07 Dec 2026 22:58:04 +0000
Message-ID: <598990.patch.bfdb5229b654@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/bfdb5229b654eaeecda9d2b6ec16e9baba321070
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocserv/package.nix | 32 +++++++++++++++++++++++-------
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/oc/ocserv/package.nix b/pkgs/by-name/oc/ocserv/package.nix
index d8adf9c6105b..826b7c2b1565 100644
--- a/pkgs/by-name/oc/ocserv/package.nix
+++ b/pkgs/by-name/oc/ocserv/package.nix
@@ -2,10 +2,10 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  autoreconfHook,
+  meson,
   pkg-config,
   ipcalc,
-  nettle,
+  nettle_4,
   gnutls,
   libev,
   protobufc,
@@ -19,31 +19,41 @@
   pam,
   libxcrypt,
   oath-toolkit,
+  radcli,
+  krb5,
+  libtasn1,
+  libnl,
+  libmaxminddb,
+  systemdLibs,
+  ninja,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocserv";
-  version = "1.4.1";
+  version = "1.6.1";
 
   src = fetchFromGitLab {
     owner = "openconnect";
     repo = "ocserv";
     tag = finalAttrs.version;
-    hash = "sha256-CaMUQd4J4g9gPWfJyUqO+IVFE1O3LjiODxFkDXSm9io=";
+    hash = "sha256-OthfOWjfPs/KLh6Tn04QgGq2ijiTl3unt4sBfFdlLnw=";
   };
 
   nativeBuildInputs = [
-    autoreconfHook
+    meson
     gperf
     pkg-config
     ronn
+    ninja
+    protobufc
+    libtasn1
   ];
   buildInputs = [
+    libtasn1
     ipcalc
-    nettle
+    nettle_4
     gnutls
     libev
-    protobufc
     guile
     geoip
     libseccomp
@@ -52,8 +62,16 @@ stdenv.mkDerivation (finalAttrs: {
     pam
     libxcrypt
     oath-toolkit
+    radcli
+    krb5
+    libnl
+    libmaxminddb
+    systemdLibs
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://gitlab.com/openconnect/ocserv";
     license = lib.licenses.gpl2Plus;
