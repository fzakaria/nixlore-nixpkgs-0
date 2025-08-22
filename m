From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] nixos/tests/predictable-interface-names: Explicitly set 'boot.initrd.systemd.enable'
Date: Fri, 22 Aug 2025 05:45:23 +0000
Message-ID: <435781.patch.fef6d22a872d@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781/commits/fef6d22a872d14381771490b9e3c872fad3084ff
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/predictable-interface-names.nix | 26 +++++++++++----------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
index 8ab29a73cd4f..0bf2afce7a39 100644
--- a/nixos/tests/predictable-interface-names.nix
+++ b/nixos/tests/predictable-interface-names.nix
@@ -63,18 +63,20 @@ pkgs.lib.listToAttrs (
             # Check if predictable interface names are working in stage-1
             boot.initrd.postDeviceCommands = lib.mkIf (!systemdStage1) script;
 
-            boot.initrd.systemd = lib.mkIf systemdStage1 {
-              enable = true;
-              initrdBin = [ pkgs.iproute2 ];
-              services.systemd-udev-settle.wantedBy = [ "initrd.target" ];
-              services.check-interfaces = {
-                requiredBy = [ "initrd.target" ];
-                after = [ "systemd-udev-settle.service" ];
-                serviceConfig.Type = "oneshot";
-                path = [ pkgs.iproute2 ];
-                inherit script;
-              };
-            };
+            boot.initrd.systemd = lib.mkMerge [
+              { enable = systemdStage1; }
+              (lib.mkIf systemdStage1 {
+                initrdBin = [ pkgs.iproute2 ];
+                services.systemd-udev-settle.wantedBy = [ "initrd.target" ];
+                services.check-interfaces = {
+                  requiredBy = [ "initrd.target" ];
+                  after = [ "systemd-udev-settle.service" ];
+                  serviceConfig.Type = "oneshot";
+                  path = [ pkgs.iproute2 ];
+                  inherit script;
+                };
+              })
+            ];
           };
 
         testScript = ''
