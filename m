From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/tests/varnish,vinyl-cache: make runnable on darwin
Date: Wed, 12 Aug 2026 09:14:55 +0000
Message-ID: <551799.patch.d568d8cc5177@nixpkgs.nixlore.dev>
In-Reply-To: <551799@nixpkgs.nixlore.dev>
References: <551799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551799/commits/d568d8cc5177bfcb2963da4f76f98cf5e17f43ca
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix   | 4 ++--
 nixos/tests/varnish.nix     | 4 +++-
 nixos/tests/vinyl-cache.nix | 3 ++-
 3 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 418c623aef1f..a7b4efe147dc 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1993,7 +1993,7 @@ in
   v2ray = runTest ./v2ray.nix;
   varnish80 = runTest {
     imports = [ ./varnish.nix ];
-    _module.args.package = pkgs.varnish80;
+    _module.args.package = guestPkgs.varnish80;
   };
   vault = runTest ./vault.nix;
   vault-agent = runTest ./vault-agent.nix;
@@ -2011,7 +2011,7 @@ in
   vikunja = runTest ./vikunja.nix;
   vinyl-cache_9 = runTest {
     imports = [ ./vinyl-cache.nix ];
-    _module.args.package = pkgs.vinyl-cache_9;
+    _module.args.package = guestPkgs.vinyl-cache_9;
   };
   virtualbox = handleTestOn [ "x86_64-linux" ] ./virtualbox.nix { };
   vm-variant = handleTest ./vm-variant.nix { };
diff --git a/nixos/tests/varnish.nix b/nixos/tests/varnish.nix
index f86c94689145..2458fdbf5135 100644
--- a/nixos/tests/varnish.nix
+++ b/nixos/tests/varnish.nix
@@ -1,5 +1,7 @@
-{ pkgs, package, ... }:
+{ config, package, ... }:
 let
+  pkgs = config.node.pkgs;
+
   testPath = pkgs.hello;
 
   # Same stateDir logic as in nixos/modules/services/web-servers/varnish/default.nix
diff --git a/nixos/tests/vinyl-cache.nix b/nixos/tests/vinyl-cache.nix
index 6e9d351f1f6f..f2a52ae507d3 100644
--- a/nixos/tests/vinyl-cache.nix
+++ b/nixos/tests/vinyl-cache.nix
@@ -1,10 +1,11 @@
 {
-  pkgs,
+  config,
   package,
   lib,
   ...
 }:
 let
+  pkgs = config.node.pkgs;
   testPath = pkgs.hello;
 in
 {
