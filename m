From: "Ravi Arnan" <raviarnankeren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xautolock: use escapeSystemdExecArgs for ExecStart arguments
Date: Mon, 31 Aug 2026 16:12:56 +0000
Message-ID: <558461.patch.ac30e0953b40@nixpkgs.nixlore.dev>
In-Reply-To: <558461@nixpkgs.nixlore.dev>
References: <558461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558461/commits/ac30e0953b404e557f5cca35434968c7b126651a
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ExecStart is parsed by systemd's exec-line parser, not a POSIX shell.
The module previously wrapped command paths in manual single quotes
which break on values containing embedded quotes. Replaced with
utils.escapeSystemdExecArgs, which uses systemd-native escaping
(JSON-based quoting with %/$ escaping).

This also splits the flag-value pairs into separate list elements,
letting escapeSystemdExecArgs handle quoting uniformly instead of
relying on string interpolation with concatStringsSep.
---
 nixos/modules/services/x11/xautolock.nix | 28 +++++++++++++++---------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/x11/xautolock.nix b/nixos/modules/services/x11/xautolock.nix
index ecb9f7786474..4d6c2f31a967 100644
--- a/nixos/modules/services/x11/xautolock.nix
+++ b/nixos/modules/services/x11/xautolock.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
@@ -108,24 +109,31 @@ in
       description = "xautolock service";
       wantedBy = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
-      serviceConfig = with lib; {
-        ExecStart = strings.concatStringsSep " " (
+      serviceConfig = {
+        ExecStart = utils.escapeSystemdExecArgs (
           [
-            "${pkgs.xautolock}/bin/xautolock"
+            (getExe pkgs.xautolock)
             "-noclose"
-            "-time ${toString cfg.time}"
-            "-locker '${cfg.locker}'"
+            "-time"
+            (toString cfg.time)
+            "-locker"
+            cfg.locker
           ]
           ++ optionals cfg.enableNotifier [
-            "-notify ${toString cfg.notify}"
-            "-notifier '${cfg.notifier}'"
+            "-notify"
+            (toString cfg.notify)
+            "-notifier"
+            cfg.notifier
           ]
           ++ optionals (cfg.nowlocker != null) [
-            "-nowlocker '${cfg.nowlocker}'"
+            "-nowlocker"
+            cfg.nowlocker
           ]
           ++ optionals (cfg.killer != null) [
-            "-killer '${cfg.killer}'"
-            "-killtime ${toString cfg.killtime}"
+            "-killer"
+            cfg.killer
+            "-killtime"
+            (toString cfg.killtime)
           ]
           ++ cfg.extraOptions
         );
