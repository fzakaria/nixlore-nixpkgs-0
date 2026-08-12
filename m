From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/tests: remove/disallow unused arguments
Date: Wed, 12 Aug 2026 09:14:58 +0000
Message-ID: <551799.patch.fd48c0091614@nixpkgs.nixlore.dev>
In-Reply-To: <551799@nixpkgs.nixlore.dev>
References: <551799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551799/commits/fd48c009161437b5cd4d8f631598fd768567ecf2
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are normal imports, so the calls are normal calls, where we
don't want unused arguments to go unnoticed.
---
 nixos/tests/all-tests.nix                                | 2 +-
 nixos/tests/calibre-server.nix                           | 1 -
 nixos/tests/certmgr.nix                                  | 2 +-
 nixos/tests/etcd/default.nix                             | 1 -
 nixos/tests/hadoop/default.nix                           | 2 +-
 nixos/tests/limine/default.nix                           | 1 -
 nixos/tests/nginx-http3.nix                              | 2 +-
 nixos/tests/nginx-variants.nix                           | 2 +-
 nixos/tests/nixos-test-driver/options-doc-regression.nix | 1 -
 nixos/tests/rancher/default.nix                          | 1 -
 nixos/tests/systemd-boot.nix                             | 1 -
 nixos/tests/web-apps/writefreely.nix                     | 5 +----
 nixos/tests/windmill/default.nix                         | 2 +-
 13 files changed, 7 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 75c0cb2e2971..407e411f4479 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1281,7 +1281,7 @@ in
   nginx-status-page = runTest ./nginx-status-page.nix;
   nginx-tmpdir = runTest ./nginx-tmpdir.nix;
   nginx-unix-socket = runTest ./nginx-unix-socket.nix;
-  nginx-variants = import ./nginx-variants.nix { inherit pkgs runTest; };
+  nginx-variants = import ./nginx-variants.nix { inherit runTest; };
   nifi = runTestOn [ "x86_64-linux" ] ./web-apps/nifi.nix;
   nimdow = runTest ./nimdow.nix;
   nipap = runTest ./web-apps/nipap.nix;
diff --git a/nixos/tests/calibre-server.nix b/nixos/tests/calibre-server.nix
index ce4c92cc96bf..77b92709042d 100644
--- a/nixos/tests/calibre-server.nix
+++ b/nixos/tests/calibre-server.nix
@@ -1,7 +1,6 @@
 {
   pkgs,
   runTest,
-  ...
 }:
 
 let
diff --git a/nixos/tests/certmgr.nix b/nixos/tests/certmgr.nix
index 44d4af92017a..9f5cc2a1cb7c 100644
--- a/nixos/tests/certmgr.nix
+++ b/nixos/tests/certmgr.nix
@@ -1,4 +1,4 @@
-{ runTest, pkgs, ... }:
+{ runTest, pkgs }:
 
 let
   authKey = pkgs.writeText "auth-key" "1234ABCD";
diff --git a/nixos/tests/etcd/default.nix b/nixos/tests/etcd/default.nix
index 16e605550136..348047b3ed6c 100644
--- a/nixos/tests/etcd/default.nix
+++ b/nixos/tests/etcd/default.nix
@@ -1,7 +1,6 @@
 {
   pkgs,
   runTest,
-  ...
 }:
 
 let
diff --git a/nixos/tests/hadoop/default.nix b/nixos/tests/hadoop/default.nix
index aef5bd79e359..2d19c94bd6ca 100644
--- a/nixos/tests/hadoop/default.nix
+++ b/nixos/tests/hadoop/default.nix
@@ -1,4 +1,4 @@
-{ handleTestOn, package, ... }:
+{ handleTestOn, package }:
 
 {
   all = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./hadoop.nix {
diff --git a/nixos/tests/limine/default.nix b/nixos/tests/limine/default.nix
index debce99b0fd8..dc3bfdcae30c 100644
--- a/nixos/tests/limine/default.nix
+++ b/nixos/tests/limine/default.nix
@@ -1,6 +1,5 @@
 {
   runTest,
-  ...
 }:
 {
   additionalFiles = runTest ./additional-files.nix;
diff --git a/nixos/tests/nginx-http3.nix b/nixos/tests/nginx-http3.nix
index 5a301f3a06b5..02283a3c5601 100644
--- a/nixos/tests/nginx-http3.nix
+++ b/nixos/tests/nginx-http3.nix
@@ -1,4 +1,4 @@
-{ pkgs, runTest, ... }:
+{ pkgs, runTest }:
 let
   hosts = ''
     192.168.2.101 acme.test
diff --git a/nixos/tests/nginx-variants.nix b/nixos/tests/nginx-variants.nix
index 482c95e89f0c..9511f6612b10 100644
--- a/nixos/tests/nginx-variants.nix
+++ b/nixos/tests/nginx-variants.nix
@@ -1,4 +1,4 @@
-{ pkgs, runTest, ... }:
+{ runTest }:
 builtins.listToAttrs (
   map
     (packageName: {
diff --git a/nixos/tests/nixos-test-driver/options-doc-regression.nix b/nixos/tests/nixos-test-driver/options-doc-regression.nix
index 72ef8abe863d..10d985fbf138 100644
--- a/nixos/tests/nixos-test-driver/options-doc-regression.nix
+++ b/nixos/tests/nixos-test-driver/options-doc-regression.nix
@@ -21,7 +21,6 @@
 
 {
   pkgs,
-  ...
 }:
 let
   evalConfig = import ../../lib/eval-config.nix;
diff --git a/nixos/tests/rancher/default.nix b/nixos/tests/rancher/default.nix
index 82ddc2a292e8..5bd7a9dd9b2e 100644
--- a/nixos/tests/rancher/default.nix
+++ b/nixos/tests/rancher/default.nix
@@ -4,7 +4,6 @@
   lib,
   # service/package name to test
   rancherDistro,
-  ...
 }:
 let
   allPackages = lib.filterAttrs (
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 32cd0fe74bd0..93e58b8eabf2 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -2,7 +2,6 @@
   runTest,
   runTestOn,
   lib,
-  ...
 }:
 
 let
diff --git a/nixos/tests/web-apps/writefreely.nix b/nixos/tests/web-apps/writefreely.nix
index fe9889e75332..86fb284f1dde 100644
--- a/nixos/tests/web-apps/writefreely.nix
+++ b/nixos/tests/web-apps/writefreely.nix
@@ -1,7 +1,4 @@
-{
-  runTest,
-  ...
-}:
+{ runTest }:
 
 let
   writefreelyTest =
diff --git a/nixos/tests/windmill/default.nix b/nixos/tests/windmill/default.nix
index 3d432f19dd4b..c4e1eafffc27 100644
--- a/nixos/tests/windmill/default.nix
+++ b/nixos/tests/windmill/default.nix
@@ -1,4 +1,4 @@
-{ runTest, ... }:
+{ runTest }:
 {
   apiIntegration = runTest ./api-integration.nix;
 }
