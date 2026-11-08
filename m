From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pebble: 2.6.0 -> 2.10.1
Date: Sun, 08 Nov 2026 00:13:22 +0000
Message-ID: <584762.patch.e8fb50370e6d@nixpkgs.nixlore.dev>
In-Reply-To: <584762@nixpkgs.nixlore.dev>
References: <584762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584762/commits/e8fb50370e6de95c24d15b09356ac49cadc6966f
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/letsencrypt/pebble/releases/tag/v2.10.1

pebble-challtestsrv renamed -dns01 to -dnsserver, so update the acme
dns01 and pangolin tests accordingly. Tests now bind UDP sockets on
localhost, so allow local networking on darwin.
---
 nixos/tests/acme/dns01.nix         | 2 +-
 nixos/tests/pangolin.nix           | 2 +-
 pkgs/by-name/pe/pebble/package.nix | 7 +++++--
 3 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/acme/dns01.nix b/nixos/tests/acme/dns01.nix
index c31f9b9c8d0f..66c590e19601 100644
--- a/nixos/tests/acme/dns01.nix
+++ b/nixos/tests/acme/dns01.nix
@@ -62,7 +62,7 @@ in
           description = "Pebble ACME challenge test server";
           wantedBy = [ "network.target" ];
           serviceConfig = {
-            ExecStart = "${pkgs.pebble}/bin/pebble-challtestsrv -dns01 ':53' -defaultIPv6 '' -defaultIPv4 '${nodes.client.networking.primaryIPAddress}'";
+            ExecStart = "${pkgs.pebble}/bin/pebble-challtestsrv -dnsserver ':53' -defaultIPv6 '' -defaultIPv4 '${nodes.client.networking.primaryIPAddress}'";
             # Required to bind on privileged ports.
             AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
           };
diff --git a/nixos/tests/pangolin.nix b/nixos/tests/pangolin.nix
index dc69f8116ae1..43f9c844672f 100644
--- a/nixos/tests/pangolin.nix
+++ b/nixos/tests/pangolin.nix
@@ -59,7 +59,7 @@ in
           description = "Pebble ACME challenge test server";
           wantedBy = [ "network.target" ];
           serviceConfig = {
-            ExecStart = "${lib.getExe' pkgs.pebble "pebble-challtestsrv"} -dns01 ':53' -defaultIPv6 '' -defaultIPv4 '${nodes.VPS.networking.primaryIPAddress}'";
+            ExecStart = "${lib.getExe' pkgs.pebble "pebble-challtestsrv"} -dnsserver ':53' -defaultIPv6 '' -defaultIPv4 '${nodes.VPS.networking.primaryIPAddress}'";
             # Required to bind on privileged ports.
             AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
           };
diff --git a/pkgs/by-name/pe/pebble/package.nix b/pkgs/by-name/pe/pebble/package.nix
index 418e499bd84a..82ca38e865cc 100644
--- a/pkgs/by-name/pe/pebble/package.nix
+++ b/pkgs/by-name/pe/pebble/package.nix
@@ -7,17 +7,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "pebble";
-  version = "2.6.0";
+  version = "2.10.1";
 
   src = fetchFromGitHub {
     owner = "letsencrypt";
     repo = "pebble";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-YPU/bl7h6rOWg+5ut0Thn2UupeKpJ7u4KXc2svIeZEM=";
+    hash = "sha256-O9lVC/GhbN3R7RuWZzr1kznbz0ffr+qdNSa/FpVTWzY=";
   };
 
   vendorHash = null;
 
+  # Tests bind UDP listeners on localhost
+  __darwinAllowLocalNetworking = true;
+
   ldflags = [
     "-s"
     "-w"
