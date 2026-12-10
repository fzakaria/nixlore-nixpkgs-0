From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] ocserv: 1.4.1 -> 1.6.1
Date: Thu, 10 Dec 2026 17:37:14 +0000
Message-ID: <600436.patch.f04622c39156@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/f04622c391563718ffcaba0cf065a8941529c661
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocserv/package.nix | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/oc/ocserv/package.nix b/pkgs/by-name/oc/ocserv/package.nix
index d8adf9c6105b..45970e202e8c 100644
--- a/pkgs/by-name/oc/ocserv/package.nix
+++ b/pkgs/by-name/oc/ocserv/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  autoreconfHook,
+  meson,
   pkg-config,
   ipcalc,
   nettle,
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
     nettle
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
