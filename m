From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libzdb: 3.4.1 -> 3.5.0, adopt
Date: Wed, 11 Feb 2026 18:03:56 +0000
Message-ID: <489486.patch.3023c5bbf05c@nixpkgs.nixlore.dev>
In-Reply-To: <489486@nixpkgs.nixlore.dev>
References: <489486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489486/commits/3023c5bbf05caf8c34c5cee7ef7c811990a54105
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzdb/package.nix | 41 ++++++++++++++++++++++++------
 1 file changed, 33 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libzdb/package.nix b/pkgs/by-name/li/libzdb/package.nix
index 8238ba41117d..3ccb1f6d9388 100644
--- a/pkgs/by-name/li/libzdb/package.nix
+++ b/pkgs/by-name/li/libzdb/package.nix
@@ -1,26 +1,51 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromBitbucket,
+  nix-update-script,
+  autoconf,
+  automake,
+  libtool,
+  re2c,
   sqlite,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.4.1";
+  version = "3.5.0";
   pname = "libzdb";
 
-  src = fetchurl {
-    url = "https://www.tildeslash.com/libzdb/dist/libzdb-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-W0Yz/CoWiA93YZf0BF9i7421Bi9jAw+iIQEdS4XXNss=";
+  src = fetchFromBitbucket {
+    owner = "tildeslash";
+    repo = "libzdb";
+    tag = "release-${lib.replaceString "." "-" finalAttrs.version}";
+    hash = "sha256-fZSTu/BGIFsbEHSB/+2SObb9myg+Iyc1IDxnpv/EEhU=";
   };
 
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    re2c
+  ];
   buildInputs = [ sqlite ];
 
+  strictDeps = true;
+
+  preConfigure = "sh ./bootstrap";
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "release-(\\d+)-(\\d+)-(\\d+)"
+    ];
+  };
+
   meta = {
-    homepage = "http://www.tildeslash.com/libzdb/";
     description = "Small, easy to use Open Source Database Connection Pool Library";
-    license = lib.licenses.gpl3;
+    homepage = "http://www.tildeslash.com/libzdb/";
+    downloadPage = "https://bitbucket.org/tildeslash/libzdb/";
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ maevii ];
   };
 })
