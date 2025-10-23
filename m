From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nebula-lighthouse-service: review feedback
Date: Thu, 23 Oct 2025 11:15:13 +0000
Message-ID: <454855.patch.8f7faf939af0@nixpkgs.nixlore.dev>
In-Reply-To: <454855@nixpkgs.nixlore.dev>
References: <454855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454855/commits/8f7faf939af05bc9a2587e4881bf0d7cf1972830
X-GitHub-Login: bloominstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2511.section.md      |  2 +-
 .../services/networking/nebula-lighthouse-service.nix  |  6 +++---
 nixos/tests/all-tests.nix                              |  2 +-
 pkgs/by-name/ne/nebula-lighthouse-service/package.nix  | 10 +++++++++-
 4 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 9bfbf1ea13b1..a1877303f482 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -128,7 +128,7 @@
 
 - [dwl](https://codeberg.org/dwl/dwl), a compact, hackable compositor for Wayland based on wlroots. Available as [programs.dwl](#opt-programs.dwl.enable).
 
-- [nebula-lighthouse-service](https://github.com/manuels/nebula-lighthouse-service), a public nebula lighthouse service. Avaliable as [services.nebula-lighthouse-service](#opt-services.nebula-lighthouse-service.enable).
+- [nebula-lighthouse-service](https://github.com/manuels/nebula-lighthouse-service), a public Nebula VPN lighthouse service. Available as [services.nebula-lighthouse-service](#opt-services.nebula-lighthouse-service.enable).
 
 - [angrr](https://github.com/linyinfeng/angrr), a service that automatically cleans up old auto GC roots. Available as [services.angrr](#opt-services.angrr.enable).
 
diff --git a/nixos/modules/services/networking/nebula-lighthouse-service.nix b/nixos/modules/services/networking/nebula-lighthouse-service.nix
index 758c2112e6f1..0c747129d447 100644
--- a/nixos/modules/services/networking/nebula-lighthouse-service.nix
+++ b/nixos/modules/services/networking/nebula-lighthouse-service.nix
@@ -12,19 +12,19 @@ in
 {
 
   options.services.nebula-lighthouse-service = {
-    enable = lib.mkEnableOption ''If enabled, NixOS will enable a systemd unit for nebula-lighthouse-service'';
+    enable = lib.mkEnableOption "nebula-lighthouse-service";
     settings = lib.mkOption {
       type = settingsFormat.type;
       default = { };
       description = ''
         Configuration for nebula-lighthouse-service.
       '';
-      example = ''
+      example = {
         max-port = 65535;
         min-port = 49152;
         "webserver.ip" = "127.0.0.1";
         "webserver.port" = 8080;
-      '';
+      };
     };
   };
 
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0c5f6b9fbc16..506a47002552 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1011,9 +1011,9 @@ in
     defaults.services.ncps.cache.dataPath = "/path/to/ncps";
   };
   ndppd = runTest ./ndppd.nix;
+  nebula-lighthouse-service = runTest ./nebula-lighthouse-service.nix;
   nebula.connectivity = runTest ./nebula/connectivity.nix;
   nebula.reload = runTest ./nebula/reload.nix;
-  nebula-lighthouse-service = runTest ./nebula-lighthouse-service.nix;
   neo4j = runTest ./neo4j.nix;
   netbird = runTest ./netbird.nix;
   netbox-upgrade = runTest ./web-apps/netbox-upgrade.nix;
diff --git a/pkgs/by-name/ne/nebula-lighthouse-service/package.nix b/pkgs/by-name/ne/nebula-lighthouse-service/package.nix
index c1a2bfc49a7b..47c431ec67af 100644
--- a/pkgs/by-name/ne/nebula-lighthouse-service/package.nix
+++ b/pkgs/by-name/ne/nebula-lighthouse-service/package.nix
@@ -4,6 +4,7 @@
   python3Packages,
   nebula,
   nixosTests,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -28,6 +29,7 @@ python3Packages.buildPythonApplication rec {
       --replace-fail 'uvicorn==0.35.0' 'uvicorn' \
       --replace-fail 'python-multipart==0.0.20' 'python-multipart'
   '';
+
   build-system = with python3Packages; [
     setuptools
     wheel
@@ -50,8 +52,14 @@ python3Packages.buildPythonApplication rec {
     nebula-lighthouse-service = nixosTests.nebula-lighthouse-service;
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    description = "Public Nebula VPN Lighthouse Service, you can use it in case you don’t have a publicly accessible server to run your own Nebula Lighthouse";
+    description = "Public Nebula VPN Lighthouse Service";
+    longDescription = ''
+      In case you don't have a publicly accessible server to run your own Nebula VPN lighthouse,
+      you can use a public nebula-lighthouse-service instance without passing traffic through it.
+    '';
     homepage = "https://github.com/manuels/nebula-lighthouse-service";
     license = lib.licenses.agpl3Only;
     platforms = lib.platforms.linux;
