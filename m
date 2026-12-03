From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] openafs: Use configureFlags attribute
Date: Thu, 03 Dec 2026 21:05:33 +0000
Message-ID: <597211.patch.a5cc3173e1c8@nixpkgs.nixlore.dev>
In-Reply-To: <597211@nixpkgs.nixlore.dev>
References: <597211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597211/commits/a5cc3173e1c8c168d073ebfd2f48ba783d799074
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/op/openafs/package.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/openafs/package.nix b/pkgs/by-name/op/openafs/package.nix
index a85073467b01..5b1ba5df8811 100644
--- a/pkgs/by-name/op/openafs/package.nix
+++ b/pkgs/by-name/op/openafs/package.nix
@@ -69,6 +69,17 @@ stdenv.mkDerivation {
   # Makefiles don't include install targets for all new shared libs, yet.
   dontDisableStatic = true;
 
+  configureFlags = [
+    "--with-krb5"
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+    "--disable-kernel-module"
+    "--disable-fuse-client"
+    "--with-docbook-stylesheets=${docbook_xsl}/share/xml/docbook-xsl"
+  ]
+  ++ lib.optional withTsm "--enable-tivoli-tsm"
+  ++ lib.optional (!withNcurses) "--disable-gtx";
+
   preConfigure = ''
     patchShebangs .
     for i in ./doc/xml/{AdminGuide,QuickStartUnix,UserGuide}/*000.xml; do
@@ -77,18 +88,6 @@ stdenv.mkDerivation {
     done
 
     ./regen.sh
-
-
-    configureFlagsArray=(
-      "--with-krb5"
-      "--sysconfdir=/etc"
-      "--localstatedir=/var"
-      "--disable-kernel-module"
-      "--disable-fuse-client"
-      "--with-docbook-stylesheets=${docbook_xsl}/share/xml/docbook-xsl"
-      ${lib.optionalString withTsm "--enable-tivoli-tsm"}
-      ${lib.optionalString (!withNcurses) "--disable-gtx"}
-    )
   ''
   + lib.optionalString withTsm ''
     export XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I${tsm-client}/opt/tivoli/tsm/client/api/bin64/sample -DXBSA_TSMLIB=\\\"${tsm-client}/lib64/libApiTSM64.so\\\""
