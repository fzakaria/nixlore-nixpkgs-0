From: "hexchen" <hexchen@lilwit.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdmr: fix darwin build
Date: Fri, 26 Sep 2025 23:34:30 +0000
Message-ID: <446482.patch.2825dc337d38@nixpkgs.nixlore.dev>
In-Reply-To: <446482@nixpkgs.nixlore.dev>
References: <446482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446482/commits/2825dc337d38fc64ff16864af6be38d8a4219c88
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdmr/package.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/qd/qdmr/package.nix b/pkgs/by-name/qd/qdmr/package.nix
index 9e5ac1f5ab56..0875c3b3e14c 100644
--- a/pkgs/by-name/qd/qdmr/package.nix
+++ b/pkgs/by-name/qd/qdmr/package.nix
@@ -42,18 +42,27 @@ stdenv.mkDerivation rec {
     yaml-cpp
   ];
 
-  postPatch = lib.optionalString isLinux ''
-    substituteInPlace doc/docbook_man.debian.xsl \
-      --replace /usr/share/xml/docbook/stylesheet/docbook-xsl/manpages/docbook\.xsl ${docbook_xsl_ns}/xml/xsl/docbook/manpages/docbook.xsl
-  '';
+  postPatch =
+    let
+      file = "doc/docbook_man.${if isLinux then "debian" else "macports"}.xsl";
+      path =
+        if isLinux then
+          "/usr/share/xml/docbook/stylesheet/docbook-xsl"
+        else
+          "/opt/local/share/xsl/docbook-xsl-nons";
+    in
+    ''
+      substituteInPlace ${file} \
+        --replace ${path}/manpages/docbook\.xsl ${docbook_xsl_ns}/xml/xsl/docbook/manpages/docbook.xsl
+    '';
 
   cmakeFlags = [
     "-DBUILD_MAN=ON"
+    "-DCMAKE_INSTALL_FULL_MANDIR=share/man"
     "-DINSTALL_UDEV_RULES=OFF"
   ];
 
-  postInstall = ''
-    installManPage doc/dmrconf.1 doc/qdmr.1
+  postInstall = lib.optionalString isLinux ''
     mkdir -p "$out/etc/udev/rules.d"
     cp ${src}/dist/99-qdmr.rules $out/etc/udev/rules.d/
   '';
@@ -65,6 +74,6 @@ stdenv.mkDerivation rec {
     homepage = "https://dm3mat.darc.de/qdmr/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ _0x4A6F ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
