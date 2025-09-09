From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/ifstate: deuplicate common initrd and non-initrd service config
Date: Tue, 09 Sep 2025 19:13:52 +0000
Message-ID: <441561.patch.25863e23a244@nixpkgs.nixlore.dev>
In-Reply-To: <441561@nixpkgs.nixlore.dev>
References: <441561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441561/commits/25863e23a244f845d1459c03c0aa54f31694bddd
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ifstate.nix | 79 +++++++------------
 1 file changed, 29 insertions(+), 50 deletions(-)

diff --git a/nixos/modules/services/networking/ifstate.nix b/nixos/modules/services/networking/ifstate.nix
index f7a8222fdaaa..167155a2de0f 100644
--- a/nixos/modules/services/networking/ifstate.nix
+++ b/nixos/modules/services/networking/ifstate.nix
@@ -66,6 +66,33 @@ let
     "wireguard" = [ "wireguard" ];
     "xfrm" = [ "xfrm_interface" ];
   };
+  # https://github.com/systemd/systemd/blob/main/units/systemd-networkd.service.in
+  commonServiceConfig = {
+    after = [
+      "systemd-udevd.service"
+      "network-pre.target"
+      "systemd-sysusers.service"
+      "systemd-sysctl.service"
+    ];
+    before = [
+      "network.target"
+      "multi-user.target"
+      "shutdown.target"
+      "initrd-switch-root.target"
+    ];
+    conflicts = [
+      "shutdown.target"
+      "initrd-switch-root.target"
+    ];
+    wants = [
+      "network.target"
+    ];
+
+    unitConfig = {
+      # Avoid default dependencies like "basic.target", which prevents ifstate from starting before luks is unlocked.
+      DefaultDependencies = "no";
+    };
+  };
 in
 {
   meta.maintainers = with lib.maintainers; [ marcel ];
@@ -150,36 +177,12 @@ in
         etc."ifstate/ifstate.yaml".source = settingsFormat.generate "ifstate.yaml" cfg.settings cfg.package;
       };
 
-      systemd.services.ifstate = {
+      systemd.services.ifstate = commonServiceConfig // {
         description = "IfState";
 
         wantedBy = [
           "multi-user.target"
         ];
-        after = [
-          "systemd-udevd.service"
-          "network-pre.target"
-          "systemd-sysusers.service"
-          "systemd-sysctl.service"
-        ];
-        before = [
-          "network.target"
-          "multi-user.target"
-          "shutdown.target"
-          "initrd-switch-root.target"
-        ];
-        conflicts = [
-          "shutdown.target"
-          "initrd-switch-root.target"
-        ];
-        wants = [
-          "network.target"
-        ];
-
-        unitConfig = {
-          # Avoid default dependencies like "basic.target", which prevents ifstate from starting before luks is unlocked.
-          DefaultDependencies = "no";
-        };
 
         # mount is always available on nixos, avoid adding additional store paths to the closure
         path = [ "/run/wrappers" ];
@@ -270,36 +273,12 @@ in
             "remote-fs.target"
           ];
 
-          services.ifstate-initrd = {
+          services.ifstate-initrd = commonServiceConfig // {
             description = "IfState initrd";
 
             wantedBy = [
               "initrd.target"
             ];
-            after = [
-              "systemd-udevd.service"
-              "network-pre.target"
-              "systemd-sysusers.service"
-              "systemd-sysctl.service"
-            ];
-            before = [
-              "network.target"
-              "multi-user.target"
-              "shutdown.target"
-              "initrd-switch-root.target"
-            ];
-            conflicts = [
-              "shutdown.target"
-              "initrd-switch-root.target"
-            ];
-            wants = [
-              "network.target"
-            ];
-
-            unitConfig = {
-              # Avoid default dependencies like "basic.target", which prevents ifstate from starting before luks is unlocked.
-              DefaultDependencies = "no";
-            };
 
             # mount is always available on nixos, avoid adding additional store paths to the closure
             # https://github.com/NixOS/nixpkgs/blob/2b8e2457ebe576ebf41ddfa8452b5b07a8d493ad/nixos/modules/system/boot/systemd/initrd.nix#L550-L551
