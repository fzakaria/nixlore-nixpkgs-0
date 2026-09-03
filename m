From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] modular-services: add `systemd.timers`
Date: Thu, 03 Sep 2026 20:58:40 +0000
Message-ID: <559642.patch.5990d9a64618@nixpkgs.nixlore.dev>
In-Reply-To: <559642@nixpkgs.nixlore.dev>
References: <559642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559642/commits/5990d9a64618b34c7ced613bc60f1494b4d5a317
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/modules/system/service/systemd/service.nix | 10 ++++++++++
 nixos/modules/system/service/systemd/system.nix  |  4 ++++
 2 files changed, 14 insertions(+)

diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
index 76814d419931..b7f28e343c1b 100644
--- a/nixos/modules/system/service/systemd/service.nix
+++ b/nixos/modules/system/service/systemd/service.nix
@@ -56,6 +56,7 @@ in
   imports = [
     (lib.mkAliasOptionModule [ "systemd" "service" ] [ "systemd" "services" "" ])
     (lib.mkAliasOptionModule [ "systemd" "socket" ] [ "systemd" "sockets" "" ])
+    (lib.mkAliasOptionModule [ "systemd" "timer" ] [ "systemd" "timers" "" ])
   ];
   options = {
     systemd.lib = mkOption {
@@ -181,6 +182,15 @@ in
       type = types.lazyAttrsOf types.deferredModule;
       default = { };
     };
+    systemd.timers = mkOption {
+      description = ''
+        Declares systemd timer units. Names will be prefixed by the service name / path.
+
+        See {option}`systemd.timers`.
+      '';
+      type = types.lazyAttrsOf types.deferredModule;
+      default = { };
+    };
 
     # Also import systemd logic into sub-services
     # extends the portable `services` option
diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
index b0b49b98e500..32c2302a4b0f 100644
--- a/nixos/modules/system/service/systemd/system.nix
+++ b/nixos/modules/system/service/systemd/system.nix
@@ -109,6 +109,10 @@ in
       serviceName: topLevelService: makeUnits "sockets" serviceName topLevelService
     ) config.system.services;
 
+    systemd.timers = concatMapAttrs (
+      serviceName: topLevelService: makeUnits "timers" serviceName topLevelService
+    ) config.system.services;
+
     environment.etc = concatMapAttrs (
       serviceName: topLevelService: makeNixosEtcFiles serviceName topLevelService
     ) config.system.services;
