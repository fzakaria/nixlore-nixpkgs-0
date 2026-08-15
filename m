From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/soju: Replace enableMessageLogging with messageStoreDriver
Date: Sat, 15 Aug 2026 12:21:16 +0000
Message-ID: <552962.patch.37e9ec2cce21@nixpkgs.nixlore.dev>
In-Reply-To: <552962@nixpkgs.nixlore.dev>
References: <552962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552962/commits/37e9ec2cce21f6cf52cabba376cab6957e682a1a
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md       |  2 ++
 nixos/modules/services/networking/soju.nix | 26 +++++++++++++++++-----
 2 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 221c454f6147..55e144efe35e 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -200,6 +200,8 @@
   - All other IDEs have directly moved to the top-level with no prefix  (e.g. `jetbrains.pycharm` -> `pycharm`).
   - `jetbrains.plugins` remains unchanged for now.
 
+- `service.soju.enableMessageLogging` option has been removed in favor of `messageStoreDriver` which supports enabling the `db` storage backend.
+
 - The ARMv5 Linux kernel build now uses a standard configuration and generates a standard compressed image instead of the deprecated legacy U‐Boot image format.
   `lib.systems.{examples,platforms}.{sheevaplug,pogoplug4}` have been unified into `lib.systems.examples.armv5tel-multiplatform`.
   Note that there is no official support for ARMv5 and it is not possible to build even a simple NixOS configuration out of the box.
diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
index b10cf91ecb83..d769514d51a1 100644
--- a/nixos/modules/services/networking/soju.nix
+++ b/nixos/modules/services/networking/soju.nix
@@ -16,13 +16,15 @@ let
   tlsCfg = optionalString (
     cfg.tlsCertificate != null
   ) "tls ${cfg.tlsCertificate} ${cfg.tlsCertificateKey}";
-  logCfg = optionalString cfg.enableMessageLogging "message-store fs ${stateDir}/logs";
+
+  messageStoreCfg =
+    if cfg.messageStoreDriver == "fs" then "fs ${stateDir}/logs" else cfg.messageStoreDriver;
 
   configFile = pkgs.writeText "soju.conf" ''
     ${listenCfg}
     hostname ${cfg.hostName}
     ${tlsCfg}
-    ${logCfg}
+    message-store ${messageStoreCfg}
     http-origin ${concatStringsSep " " cfg.httpOrigins}
     accept-proxy-ip ${concatStringsSep " " cfg.acceptProxyIP}
 
@@ -34,6 +36,14 @@ let
   '';
 in
 {
+  imports = [
+    (lib.mkChangedOptionModule
+      [ "services" "soju" "enableMessageLogging" ]
+      [ "services" "soju" "messageStoreDriver" ]
+      (config: if config.services.soju.enableMessageLogging then "fs" else "memory")
+    )
+  ];
+
   ###### interface
 
   options.services.soju = {
@@ -72,10 +82,14 @@ in
       description = "Path to server TLS certificate key.";
     };
 
-    enableMessageLogging = mkOption {
-      type = types.bool;
-      default = true;
-      description = "Whether to enable message logging.";
+    messageStoreDriver = mkOption {
+      type = types.enum [
+        "db"
+        "fs"
+        "memory"
+      ];
+      default = "fs";
+      description = "Set the storage backend for IRC messages.";
     };
 
     adminSocket.enable = mkOption {
