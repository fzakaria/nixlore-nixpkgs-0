From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keycloak: add unix socket support via junixsocket-common and junixsocket-native-common
Date: Sun, 07 Sep 2025 15:09:59 +0000
Message-ID: <440968.patch.56ee44cce80f@nixpkgs.nixlore.dev>
In-Reply-To: <440968@nixpkgs.nixlore.dev>
References: <440968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440968/commits/56ee44cce80fa9876d0b42f975b28b9168e36873
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way, keycloak can be configured to connect to PostgreSQL via unix
sockets instead of TCP/IP, using the JDBC URI syntax as described in
the junixsocket manual:

https://kohlschutter.github.io/junixsocket/dependency.html#postgresql
---
 pkgs/by-name/ke/keycloak/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 29416d37277a..85730cbd8d43 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -4,6 +4,8 @@
   fetchzip,
   makeBinaryWrapper,
   jre_headless,
+  junixsocket-common,
+  junixsocket-native-common,
   nixosTests,
   callPackage,
   confFile ? null,
@@ -58,6 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
     }
     ${lib.concatMapStringsSep "\n" (pl: "install_plugin ${lib.escapeShellArg pl}") plugins}
   ''
+  + ''
+    ln -s ${junixsocket-common}/share/java/* providers/
+    ln -s ${junixsocket-native-common}/share/java/* providers/
+  ''
   + ''
     patchShebangs bin/kc.sh
     export KC_HOME_DIR=$(pwd)
