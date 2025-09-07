From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql_jdbc: add junixsocket-common and junixsocket-native-common
Date: Sun, 07 Sep 2025 15:05:30 +0000
Message-ID: <440965.patch.0d3b03812107@nixpkgs.nixlore.dev>
In-Reply-To: <440965@nixpkgs.nixlore.dev>
References: <440965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440965/commits/0d3b03812107a63811d4aa4727982041b3440b06
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way, every Java package that uses postgresql_jdbc has automatically
support for PostgreSQL connections via unix socket using the JDBC URI
syntax as described in the junixsocket manual:

https://kohlschutter.github.io/junixsocket/dependency.html#postgresql
---
 pkgs/by-name/po/postgresql_jdbc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/po/postgresql_jdbc/package.nix b/pkgs/by-name/po/postgresql_jdbc/package.nix
index 11ca18979e58..995cc34f239a 100644
--- a/pkgs/by-name/po/postgresql_jdbc/package.nix
+++ b/pkgs/by-name/po/postgresql_jdbc/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchMavenArtifact,
+  junixsocket-common,
+  junixsocket-native-common,
 }:
 
 stdenv.mkDerivation rec {
@@ -18,6 +20,8 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     install -m444 -D $src/share/java/*postgresql-${version}.jar $out/share/java/postgresql-jdbc.jar
+    ln -s ${junixsocket-common}/share/java/* $out/share/java/
+    ln -s ${junixsocket-native-common}/share/java/* $out/share/java/
     runHook postInstall
   '';
 
