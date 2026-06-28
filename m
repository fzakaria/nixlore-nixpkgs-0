From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx.tests: migrate most to nspawn containers
Date: Sun, 28 Jun 2026 01:31:33 +0000
Message-ID: <536169.patch.b767296f886c@nixpkgs.nixlore.dev>
In-Reply-To: <536169@nixpkgs.nixlore.dev>
References: <536169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536169/commits/b767296f886cf7a6fe23f913f58bfdd9d18e6e10
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a few exceptions where one relies on specialisations and the other
was proxyprotocol.
---
 nixos/tests/nginx-auth.nix             | 3 +--
 nixos/tests/nginx-etag-compression.nix | 4 ++--
 nixos/tests/nginx-globalredirect.nix   | 2 +-
 nixos/tests/nginx-http3.nix            | 2 +-
 nixos/tests/nginx-lua.nix              | 2 +-
 nixos/tests/nginx-mime.nix             | 4 ++--
 nixos/tests/nginx-modsecurity.nix      | 2 +-
 nixos/tests/nginx-moreheaders.nix      | 2 +-
 nixos/tests/nginx-njs.nix              | 3 +--
 nixos/tests/nginx-pubhtml.nix          | 2 +-
 nixos/tests/nginx-redirectcode.nix     | 2 +-
 nixos/tests/nginx-sso.nix              | 2 +-
 nixos/tests/nginx-status-page.nix      | 4 +++-
 nixos/tests/nginx-tmpdir.nix           | 2 +-
 nixos/tests/nginx-unix-socket.nix      | 2 +-
 nixos/tests/nginx-variants.nix         | 4 ++--
 16 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/nixos/tests/nginx-auth.nix b/nixos/tests/nginx-auth.nix
index 1042eee2e0ab..97ea8a157b6b 100644
--- a/nixos/tests/nginx-auth.nix
+++ b/nixos/tests/nginx-auth.nix
@@ -1,8 +1,7 @@
-{ pkgs, ... }:
 {
   name = "nginx-auth";
 
-  nodes = {
+  containers = {
     webserver =
       { pkgs, lib, ... }:
       {
diff --git a/nixos/tests/nginx-etag-compression.nix b/nixos/tests/nginx-etag-compression.nix
index a194c6fd26b4..4604d7c23e64 100644
--- a/nixos/tests/nginx-etag-compression.nix
+++ b/nixos/tests/nginx-etag-compression.nix
@@ -2,7 +2,7 @@
 {
   name = "nginx-etag-compression";
 
-  nodes.machine =
+  containers.machine =
     { pkgs, lib, ... }:
     {
       services.nginx = {
@@ -28,7 +28,7 @@
     };
 
   testScript =
-    { nodes, ... }:
+    { containers, ... }:
     ''
       machine.wait_for_unit("nginx")
       machine.wait_for_open_port(80)
diff --git a/nixos/tests/nginx-globalredirect.nix b/nixos/tests/nginx-globalredirect.nix
index ba1c0623593b..2a6d4722114f 100644
--- a/nixos/tests/nginx-globalredirect.nix
+++ b/nixos/tests/nginx-globalredirect.nix
@@ -2,7 +2,7 @@
 {
   name = "nginx-globalredirect";
 
-  nodes = {
+  containers = {
     webserver =
       { pkgs, lib, ... }:
       {
diff --git a/nixos/tests/nginx-http3.nix b/nixos/tests/nginx-http3.nix
index 5a301f3a06b5..29a191a8d712 100644
--- a/nixos/tests/nginx-http3.nix
+++ b/nixos/tests/nginx-http3.nix
@@ -13,7 +13,7 @@ builtins.listToAttrs (
         name = "nginx-http3-${pkgs.lib.getName nginxPackage}";
         meta.maintainers = with pkgs.lib.maintainers; [ izorkin ];
 
-        nodes = {
+        containers = {
           server =
             { lib, pkgs, ... }:
             {
diff --git a/nixos/tests/nginx-lua.nix b/nixos/tests/nginx-lua.nix
index 8159882a7d5c..af4a4a33d4af 100644
--- a/nixos/tests/nginx-lua.nix
+++ b/nixos/tests/nginx-lua.nix
@@ -4,7 +4,7 @@
 
   meta.maintainers = [ lib.maintainers.kranzes ];
 
-  nodes.machine = {
+  containers.machine = {
     services.nginx = {
       enable = true;
       lua = {
diff --git a/nixos/tests/nginx-mime.nix b/nixos/tests/nginx-mime.nix
index 9752fc01370b..17572eb18286 100644
--- a/nixos/tests/nginx-mime.nix
+++ b/nixos/tests/nginx-mime.nix
@@ -1,9 +1,9 @@
-{ lib, pkgs, ... }:
+{ pkgs, ... }:
 {
   name = "nginx-mime";
   meta.maintainers = with pkgs.lib.maintainers; [ izorkin ];
 
-  nodes = {
+  containers = {
     server =
       { pkgs, ... }:
       {
diff --git a/nixos/tests/nginx-modsecurity.nix b/nixos/tests/nginx-modsecurity.nix
index f6aa58b79859..6f298f055ef6 100644
--- a/nixos/tests/nginx-modsecurity.nix
+++ b/nixos/tests/nginx-modsecurity.nix
@@ -2,7 +2,7 @@
 {
   name = "nginx-modsecurity";
 
-  nodes.machine =
+  containers.machine =
     {
       config,
       lib,
diff --git a/nixos/tests/nginx-moreheaders.nix b/nixos/tests/nginx-moreheaders.nix
index 446f0ed179e2..0f33d3b71e67 100644
--- a/nixos/tests/nginx-moreheaders.nix
+++ b/nixos/tests/nginx-moreheaders.nix
@@ -2,7 +2,7 @@
 {
   name = "nginx-more-headers";
 
-  nodes = {
+  containers = {
     webserver =
       { pkgs, ... }:
       {
diff --git a/nixos/tests/nginx-njs.nix b/nixos/tests/nginx-njs.nix
index a64bbad08e10..64955c86f995 100644
--- a/nixos/tests/nginx-njs.nix
+++ b/nixos/tests/nginx-njs.nix
@@ -1,8 +1,7 @@
-{ pkgs, lib, ... }:
 {
   name = "nginx-njs";
 
-  nodes.machine =
+  containers.machine =
     {
       config,
       lib,
diff --git a/nixos/tests/nginx-pubhtml.nix b/nixos/tests/nginx-pubhtml.nix
index a8eb87ab3db4..44f88d1a53f8 100644
--- a/nixos/tests/nginx-pubhtml.nix
+++ b/nixos/tests/nginx-pubhtml.nix
@@ -2,7 +2,7 @@
 {
   name = "nginx-pubhtml";
 
-  nodes.machine =
+  containers.machine =
     { pkgs, ... }:
     {
       systemd.services.nginx.serviceConfig.ProtectHome = "read-only";
diff --git a/nixos/tests/nginx-redirectcode.nix b/nixos/tests/nginx-redirectcode.nix
index a48b1021bb80..83d596a6ce29 100644
--- a/nixos/tests/nginx-redirectcode.nix
+++ b/nixos/tests/nginx-redirectcode.nix
@@ -3,7 +3,7 @@
   name = "nginx-redirectcode";
   meta.maintainers = with lib.maintainers; [ misterio77 ];
 
-  nodes = {
+  containers = {
     webserver =
       { pkgs, lib, ... }:
       {
diff --git a/nixos/tests/nginx-sso.nix b/nixos/tests/nginx-sso.nix
index 9926b61ae6a8..2d1bd991b643 100644
--- a/nixos/tests/nginx-sso.nix
+++ b/nixos/tests/nginx-sso.nix
@@ -5,7 +5,7 @@
     maintainers = with pkgs.lib.maintainers; [ ambroisie ];
   };
 
-  nodes.machine = {
+  containers.machine = {
     services.nginx.sso = {
       enable = true;
       configuration = {
diff --git a/nixos/tests/nginx-status-page.nix b/nixos/tests/nginx-status-page.nix
index 312cfadfd4a8..e273d23b5ff7 100644
--- a/nixos/tests/nginx-status-page.nix
+++ b/nixos/tests/nginx-status-page.nix
@@ -5,12 +5,13 @@
     maintainers = [ h7x4 ];
   };
 
-  nodes = {
+  containers = {
     webserver =
       { ... }:
       {
         virtualisation.vlans = [ 1 ];
 
+        services.resolved.enable = false;
         networking = {
           useNetworkd = true;
           useDHCP = false;
@@ -36,6 +37,7 @@
       {
         virtualisation.vlans = [ 1 ];
 
+        services.resolved.enable = false;
         networking = {
           useNetworkd = true;
           useDHCP = false;
diff --git a/nixos/tests/nginx-tmpdir.nix b/nixos/tests/nginx-tmpdir.nix
index d9dd2adefdfb..a05770910102 100644
--- a/nixos/tests/nginx-tmpdir.nix
+++ b/nixos/tests/nginx-tmpdir.nix
@@ -5,7 +5,7 @@ in
 {
   name = "nginx-tmpdir";
 
-  nodes.machine =
+  containers.machine =
     { pkgs, ... }:
     {
       environment.etc."tmpfiles.d/nginx-uploads.conf".text = "d ${dst-dir} 0755 nginx nginx 1d";
diff --git a/nixos/tests/nginx-unix-socket.nix b/nixos/tests/nginx-unix-socket.nix
index d6949227d3be..693a20d3017f 100644
--- a/nixos/tests/nginx-unix-socket.nix
+++ b/nixos/tests/nginx-unix-socket.nix
@@ -6,7 +6,7 @@ in
 {
   name = "nginx-unix-socket";
 
-  nodes = {
+  containers = {
     webserver =
       { pkgs, lib, ... }:
       {
diff --git a/nixos/tests/nginx-variants.nix b/nixos/tests/nginx-variants.nix
index a3994ad83247..b858de483865 100644
--- a/nixos/tests/nginx-variants.nix
+++ b/nixos/tests/nginx-variants.nix
@@ -1,4 +1,4 @@
-{ pkgs, runTest, ... }:
+{ runTest, ... }:
 builtins.listToAttrs (
   map
     (packageName: {
@@ -6,7 +6,7 @@ builtins.listToAttrs (
       value = runTest {
         name = "nginx-variant-${packageName}";
 
-        nodes.machine =
+        containers.machine =
           { pkgs, ... }:
           {
             services.nginx = {
