From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/adguardhome: set non-null default values for deprecated options
Date: Tue, 20 Oct 2026 10:38:06 +0000
Message-ID: <576329.patch.6556c4419a57@nixpkgs.nixlore.dev>
In-Reply-To: <576329@nixpkgs.nixlore.dev>
References: <576329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576329/commits/6556c4419a57dc9cc7fd5678a024ea3f04b9145d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/adguardhome.nix       | 31 +++++++------------
 1 file changed, 12 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
index 01fa8b0226e7..6b728770ae5e 100644
--- a/nixos/modules/services/networking/adguardhome.nix
+++ b/nixos/modules/services/networking/adguardhome.nix
@@ -82,13 +82,13 @@ in
 
     # deprecated in favor of `settings.http.address`
     host = lib.mkOption {
-      type = nullOr str;
-      default = null;
+      type = str;
+      default = defaultHost;
       visible = false;
     };
     port = lib.mkOption {
-      type = nullOr port;
-      default = null;
+      type = port;
+      default = defaultPort;
       visible = false;
     };
 
@@ -144,22 +144,15 @@ in
 
   config = lib.mkIf cfg.enable {
     warnings =
-      lib.concatMap
-        (
-          name:
-          lib.optional (cfg.${name} != null) ''
-            The option `services.adguardhome.${name}' defined in ${
-              lib.showFiles opt.${name}.files
-            } is deprecated, set `services.adguardhome.settings.http.address' instead.
-          ''
-        )
-        [
-          "host"
-          "port"
-        ];
+      (lib.optional (cfg.host != defaultHost) ''
+        The option `services.adguardhome.host' defined in ${lib.showFiles opt.host.files} is deprecated, set `services.adguardhome.settings.http.address' instead.
+      '')
+      ++ (lib.optional (cfg.port != defaultPort) ''
+        The option `services.adguardhome.port' defined in ${lib.showFiles opt.port.files} is deprecated, set `services.adguardhome.settings.http.address' instead.
+      '');
 
-    services.adguardhome.settings = lib.mkIf (cfg.host != null || cfg.port != null) {
-      http.address = "${lib.defaultTo defaultHost cfg.host}:${toString (lib.defaultTo defaultPort cfg.port)}";
+    services.adguardhome.settings = lib.mkIf (cfg.host != defaultHost || cfg.port != defaultPort) {
+      http.address = "${cfg.host}:${toString (cfg.port)}";
     };
 
     assertions = [
