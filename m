From: "Ernesto Ittig" <ernesto+git@elisedd.ar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immich: add machine-learning.{host,port} options
Date: Sun, 29 Nov 2026 23:27:54 +0000
Message-ID: <595291.patch.2b4f28d5a2a7@nixpkgs.nixlore.dev>
In-Reply-To: <595291@nixpkgs.nixlore.dev>
References: <595291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595291/commits/2b4f28d5a2a72a225cd13b7aff740a768303bfd4
X-GitHub-Login: ernestoittig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardcoding the host and port to the machine learning server is not ideal
and makes it hard to configure immich on setups with complicated
networking situations.
---
 nixos/modules/services/web-apps/immich.nix | 25 +++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index e390b8e5513e..67d0be54b965 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -234,6 +234,21 @@ in
         // {
           default = true;
         };
+      host = mkOption {
+        type = types.str;
+        default = "localhost";
+        example = ""; # all interfaces
+        # See comment for services.immich.host
+        description = ''
+          The host that immich's machine-learning server will listen on.
+          Set to an empty string (`""`) to listen on all interfaces.
+        '';
+      };
+      port = mkOption {
+        type = types.port;
+        default = 3003;
+        description = "The port that immich's machine-learning server will listen on.";
+      };
       environment = mkOption {
         type = types.submodule { freeformType = types.attrsOf types.str; };
         default = { };
@@ -414,7 +429,11 @@ in
         IMMICH_HOST = cfg.host;
         IMMICH_PORT = toString cfg.port;
         IMMICH_MEDIA_LOCATION = cfg.mediaLocation;
-        IMMICH_MACHINE_LEARNING_URL = "http://localhost:3003";
+        IMMICH_MACHINE_LEARNING_URL = "http://${
+          # The host may be "" (representing all interfaces), in which case we
+          # should replace it with localhost to form a valid URL
+          if cfg.machine-learning.host == "" then "localhost" else cfg.machine-learning.host
+        }:${toString cfg.machine-learning.port}";
       }
       // lib.optionalAttrs (cfg.settings != null) {
         IMMICH_CONFIG_FILE = "/run/immich/config.json";
@@ -425,8 +444,8 @@ in
       MACHINE_LEARNING_WORKER_TIMEOUT = "120";
       MACHINE_LEARNING_CACHE_FOLDER = "/var/cache/immich";
       XDG_CACHE_HOME = "/var/cache/immich";
-      IMMICH_HOST = "localhost";
-      IMMICH_PORT = "3003";
+      IMMICH_HOST = cfg.machine-learning.host;
+      IMMICH_PORT = toString cfg.machine-learning.port;
     };
 
     systemd.slices.system-immich = {
