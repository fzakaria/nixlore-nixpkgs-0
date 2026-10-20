From: "kjubybot" <kjubybot@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lk-jwt-service: add fullAccessHomeservers option
Date: Tue, 20 Oct 2026 07:07:01 +0000
Message-ID: <576264.patch.d3872de572da@nixpkgs.nixlore.dev>
In-Reply-To: <576264@nixpkgs.nixlore.dev>
References: <576264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576264/commits/d3872de572da22e1f4e97af60797fd95fe919948
X-GitHub-Login: kjubybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md             |  2 +-
 nixos/modules/services/matrix/lk-jwt-service.nix | 11 +++++++++++
 nixos/tests/matrix/lk-jwt-service.nix            |  2 +-
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 333747d6a40d..e564e8452240 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -267,7 +267,7 @@
 
 - `iocaine` has been updated to `3.5.1`.
 
-- `lk-jwt-service` has been updated past `0.5.0`, the `LIVEKIT_FULL_ACCESS_HOMESERVERS` config option is no longer optional.
+- `lk-jwt-service` has been updated past `0.5.0`, the `LIVEKIT_FULL_ACCESS_HOMESERVERS` environment variable is no longer optional. A relevant `fullAccessHomeservers` option is added to the service module config.
 
 - `librest` providing 0.7 ABI was removed. `librest_1_0` providing 1.0 ABI was renamed to `librest` and `librest_1_0` was kept as an alias.
 
diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
index 6adc0465e9df..75c1da6f21c6 100644
--- a/nixos/modules/services/matrix/lk-jwt-service.nix
+++ b/nixos/modules/services/matrix/lk-jwt-service.nix
@@ -34,6 +34,16 @@ in
       '';
     };
 
+    fullAccessHomeservers = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      example = "example.com";
+      description = ''
+        List of full-access homeservers.
+        Ignored when serving C-S and S-S endpoints as an application service.
+      '';
+      apply = values: lib.strings.join "," values;
+    };
+
     port = lib.mkOption {
       type = lib.types.port;
       default = 8080;
@@ -52,6 +62,7 @@ in
         LIVEKIT_URL = cfg.livekitUrl;
         LIVEKIT_JWT_BIND = ":${toString cfg.port}";
         LIVEKIT_KEY_FILE = "/run/credentials/lk-jwt-service.service/livekit-secrets";
+        LIVEKIT_FULL_ACCESS_HOMESERVERS = cfg.fullAccessHomeservers;
       };
 
       serviceConfig = {
diff --git a/nixos/tests/matrix/lk-jwt-service.nix b/nixos/tests/matrix/lk-jwt-service.nix
index 924b32025040..bda54cf99ce6 100644
--- a/nixos/tests/matrix/lk-jwt-service.nix
+++ b/nixos/tests/matrix/lk-jwt-service.nix
@@ -13,10 +13,10 @@
       keyFile = pkgs.writers.writeYAML "keys.yaml" {
         key = "f6lQGaHtM5HfgZjIcec3cOCRfiDqIine4CpZZnqdT5cE";
       };
+      fullAccessHomeservers = [ "*" ];
       livekitUrl = "wss://127.0.0.1:8100";
       port = 8000;
     };
-    systemd.services.lk-jwt-service.environment.LIVEKIT_FULL_ACCESS_HOMESERVERS = "*";
 
     environment.systemPackages = [ config.services.lk-jwt-service.package ];
   };
