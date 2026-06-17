From: =?utf-8?q?=C3=85smund_=C3=98stvold?= <aos@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyway: 12.0.0 -> 12.8.1
Date: Wed, 17 Jun 2026 08:58:04 +0000
Message-ID: <532587.patch.3cc7a811a7db@nixpkgs.nixlore.dev>
In-Reply-To: <532587@nixpkgs.nixlore.dev>
References: <532587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532587/commits/3cc7a811a7db00c90ba3845b9267a64048c063c7
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

12.8.1 adds new native-connector database plugins (notably
flyway-database-nc-cassandra) in lib/flyway. These are discovered via
Java's ServiceLoader, but instantiating them requires their JDBC driver
dependencies which live in driver subdirectories the wrapper classpath
did not include (drivers/cassandra, drivers/aws, drivers/gcp,
drivers/couchbase, drivers/mongo). Without them flyway crashes on every
invocation with a ServiceConfigurationError.

Extend the wrapper classpath with those subdirectories to match the
upstream launcher script.

Co-Authored-By: Claude Opus 4.8 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/fl/flyway/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flyway/package.nix b/pkgs/by-name/fl/flyway/package.nix
index 2aadb8c25e49..93b8680095cc 100644
--- a/pkgs/by-name/fl/flyway/package.nix
+++ b/pkgs/by-name/fl/flyway/package.nix
@@ -9,10 +9,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flyway";
-  version = "12.0.0";
+  version = "12.8.1";
   src = fetchurl {
     url = "https://github.com/flyway/flyway/releases/download/flyway-${finalAttrs.version}/flyway-commandline-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-aBAbpNL+wJ+XOS7g8Af94iCylJTE7DmlbViVxA/yV1M=";
+    sha256 = "sha256-cJLyBFM4Q1WsvB7YP0uCt/IjLK7T2b326IvFW7ePVEA=";
   };
   nativeBuildInputs = [ makeWrapper ];
   dontBuild = true;
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     done
     makeWrapper "${jre_headless}/bin/java" $out/bin/flyway \
       --add-flags "-Djava.security.egd=file:/dev/../dev/urandom" \
-      --add-flags "-classpath '$out/share/flyway/lib/*:$out/share/flyway/lib/flyway/*:$out/share/flyway/lib/aad/*:$out/share/flyway/lib/netty/*:$out/share/flyway/drivers/*'" \
+      --add-flags "-classpath '$out/share/flyway/lib/*:$out/share/flyway/lib/aad/*:$out/share/flyway/lib/flyway/*:$out/share/flyway/lib/netty/*:$out/share/flyway/drivers/*:$out/share/flyway/drivers/aws/*:$out/share/flyway/drivers/gcp/*:$out/share/flyway/drivers/cassandra/*:$out/share/flyway/drivers/couchbase/*:$out/share/flyway/drivers/mongo/*'" \
       --add-flags "org.flywaydb.commandline.Main"
   '';
   passthru.tests = {
