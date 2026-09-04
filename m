From: =?utf-8?q?Aaron_W=C3=BCrth?= <aaron.wuerth@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/radicle-ci-broker: add setting logLevel
Date: Fri, 04 Sep 2026 08:22:04 +0000
Message-ID: <559798.patch.617e3f93d695@nixpkgs.nixlore.dev>
In-Reply-To: <559798@nixpkgs.nixlore.dev>
References: <559798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559798/commits/617e3f93d695b9c44f0cad8669a8b5f8afe088e7
X-GitHub-Login: aaronwuerth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/radicle/ci-broker.nix  | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/radicle/ci-broker.nix b/nixos/modules/services/continuous-integration/radicle/ci-broker.nix
index 896e5af0657f..d5aaa4cb1d90 100644
--- a/nixos/modules/services/continuous-integration/radicle/ci-broker.nix
+++ b/nixos/modules/services/continuous-integration/radicle/ci-broker.nix
@@ -56,6 +56,16 @@ in
       default = "/var/log/radicle-ci";
     };
 
+    logLevel = lib.mkOption {
+      type = lib.types.str;
+      default = "info";
+      description = ''
+        Log level for radicle-ci-broker, set via the `RUST_LOG` environment variable. See
+        [RUST_LOG](https://docs.rs/env_logger/latest/env_logger/#enabling-logging)
+        for the format.
+      '';
+    };
+
     enableHardening = lib.mkEnableOption "systemd hardening" // {
       default = true;
       example = false;
@@ -191,7 +201,10 @@ in
       bindsTo = [ "radicle-node.service" ];
       after = [ "radicle-node.service" ];
 
-      environment = { inherit RAD_HOME; };
+      environment = {
+        inherit RAD_HOME;
+        RUST_LOG = cfg.logLevel;
+      };
 
       serviceConfig = lib.mkMerge [
         {
