From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/nextcloud: migrate mail/mysql/postgresql/objectstore to nspawn
Date: Sat, 14 Nov 2026 18:40:50 +0000
Message-ID: <588299.patch.ed865a39287a@nixpkgs.nixlore.dev>
In-Reply-To: <588299@nixpkgs.nixlore.dev>
References: <588299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588299/commits/ed865a39287a3ec1fba6b026309666f2b3e890b1
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nextcloud/default.nix             |  4 ++++
 nixos/tests/nextcloud/with-mail.nix           | 12 +++++------
 .../nextcloud/with-mysql-and-memcached.nix    |  3 ++-
 nixos/tests/nextcloud/with-objectstore.nix    | 20 +++++++++++--------
 .../nextcloud/with-postgresql-and-redis.nix   |  3 ++-
 5 files changed, 26 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index 4280b7d59a54..6e38d75380ad 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -157,15 +157,19 @@ let
         };
         with-mysql-and-memcached = {
           path = ./with-mysql-and-memcached.nix;
+          flavor = "containers";
         };
         with-postgresql-and-redis = {
           path = ./with-postgresql-and-redis.nix;
+          flavor = "containers";
         };
         with-objectstore = {
           path = ./with-objectstore.nix;
+          flavor = "containers";
         };
         with-mail = {
           path = ./with-mail.nix;
+          flavor = "containers";
         };
       };
 in
diff --git a/nixos/tests/nextcloud/with-mail.nix b/nixos/tests/nextcloud/with-mail.nix
index ace5b57ba7fa..c783710d5f09 100644
--- a/nixos/tests/nextcloud/with-mail.nix
+++ b/nixos/tests/nextcloud/with-mail.nix
@@ -2,12 +2,14 @@
   name,
   testBase,
   package,
+  flavor ? "containers",
   ...
 }:
-{
+args@{
   config,
   lib,
-  pkgs,
+  containers,
+  nodes,
   ...
 }:
 let
@@ -21,19 +23,17 @@ in
 
   imports = [ testBase ];
 
-  nodes = {
+  ${flavor} = {
     nextcloud =
       {
-        config,
         pkgs,
-        nodes,
         ...
       }:
       {
         security.pki.certificateFiles = [ certs.ca.cert ];
 
         networking.extraHosts = ''
-          ${nodes.stalwart.networking.primaryIPAddress} ${domain}
+          ${args.${flavor}.stalwart.networking.primaryIPAddress} ${domain}
         '';
 
         environment.etc."nextcloud/mail_smtppassword".text = "foobar";
diff --git a/nixos/tests/nextcloud/with-mysql-and-memcached.nix b/nixos/tests/nextcloud/with-mysql-and-memcached.nix
index 855e23108ad3..a2cbd8dffcdb 100644
--- a/nixos/tests/nextcloud/with-mysql-and-memcached.nix
+++ b/nixos/tests/nextcloud/with-mysql-and-memcached.nix
@@ -2,6 +2,7 @@
   name,
   testBase,
   package,
+  flavor ? "containers",
   ...
 }:
 
@@ -18,7 +19,7 @@
 
   imports = [ testBase ];
 
-  nodes = {
+  ${flavor} = {
     nextcloud =
       { config, pkgs, ... }:
       {
diff --git a/nixos/tests/nextcloud/with-objectstore.nix b/nixos/tests/nextcloud/with-objectstore.nix
index 10b6a9b70fad..532d2c1a9377 100644
--- a/nixos/tests/nextcloud/with-objectstore.nix
+++ b/nixos/tests/nextcloud/with-objectstore.nix
@@ -2,13 +2,16 @@
   name,
   testBase,
   package,
+  flavor ? "containers",
   ...
 }:
 
-{
+args@{
   config,
   lib,
   pkgs,
+  nodes,
+  containers,
   ...
 }:
 let
@@ -29,11 +32,10 @@ in
 
   imports = [ testBase ];
 
-  nodes = {
+  ${flavor} = {
     nextcloud =
       {
         pkgs,
-        nodes,
         ...
       }:
       {
@@ -65,12 +67,12 @@ in
         # The dummy certs are for acme.test, so we pretend that's the FQDN
         # of the garage VM.
         networking.extraHosts = ''
-          ${nodes.garage.networking.primaryIPAddress} acme.test
+          ${args.${flavor}.garage.networking.primaryIPAddress} acme.test
         '';
       };
 
     client =
-      { pkgs, nodes, ... }:
+      { pkgs, ... }:
       {
         environment.variables.AWS_CONFIG_FILE = awsCfg;
         environment.variables.AWS_CA_BUNDLE = "/etc/ssl/certs/ca-bundle.crt";
@@ -80,7 +82,7 @@ in
           (builtins.readFile ../common/acme/server/ca.cert.pem)
         ];
         networking.extraHosts = ''
-          ${nodes.garage.networking.primaryIPAddress} acme.test
+          ${args.${flavor}.garage.networking.primaryIPAddress} acme.test
         '';
       };
 
@@ -154,11 +156,13 @@ in
   '';
 
   test-helpers.extraTests =
-    { nodes, ... }:
+    { ... }:
     ''
 
       with subtest("File is not on the filesystem"):
-          nextcloud.succeed("test ! -e ${nodes.nextcloud.services.nextcloud.home}/data/root/files/test-shared-file")
+          nextcloud.succeed("test ! -e ${
+            args.${flavor}.nextcloud.services.nextcloud.home
+          }/data/root/files/test-shared-file")
 
       with subtest("Check if file is in S3"):
           files = [
diff --git a/nixos/tests/nextcloud/with-postgresql-and-redis.nix b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
index 68d364fdbf2d..7b9b66981d35 100644
--- a/nixos/tests/nextcloud/with-postgresql-and-redis.nix
+++ b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
@@ -2,6 +2,7 @@
   name,
   testBase,
   package,
+  flavor ? "containers",
   ...
 }:
 
@@ -17,7 +18,7 @@
 
   imports = [ testBase ];
 
-  nodes = {
+  ${flavor} = {
     nextcloud =
       {
         config,
