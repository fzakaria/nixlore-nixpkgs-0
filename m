From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.switchTest: split into parts to bound evaluation memory
Date: Sat, 29 Aug 2026 14:38:51 +0000
Message-ID: <557715.patch.78d301adc6b5@nixpkgs.nixlore.dev>
In-Reply-To: <557715@nixpkgs.nixlore.dev>
References: <557715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557715/commits/78d301adc6b5e7b68ba0bbb0747f4f48dd4b2dd1
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All ~80 specialisations are full NixOS evaluations alive at once, so
switchTest alone peaked at ~17 GiB RSS. Split by subtest group; the
largest part now needs under 8 GiB. switchTest keeps its name for the
services part.
---
 nixos/release-combined.nix                    |    3 +
 nixos/tests/all-tests.nix                     |   17 +-
 nixos/tests/switch-test.nix                   | 1240 +++++++++--------
 .../sw/switch-to-configuration-ng/package.nix |   10 +-
 pkgs/os-specific/linux/systemd/default.nix    |    3 +
 5 files changed, 670 insertions(+), 603 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 219f386f3789..a1925f87d2d9 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -206,6 +206,9 @@ rec {
         (onFullSupported "nixos.tests.simple-vm")
         (onFullSupported "nixos.tests.sway")
         (onFullSupported "nixos.tests.switchTest")
+        (onFullSupported "nixos.tests.switchTest-basics")
+        (onFullSupported "nixos.tests.switchTest-units")
+        (onFullSupported "nixos.tests.switchTest-user")
         (onFullSupported "nixos.tests.udisks2")
         (onFullSupported "nixos.tests.xfce")
         (onFullSupported "nixpkgs.emacs")
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index eb56b7796a98..ad42a3d906cb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1670,7 +1670,22 @@ in
   swapspace = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./swapspace.nix { };
   sway = runTest ./sway.nix;
   swayfx = runTest ./swayfx.nix;
-  switchTest = runTest ./switch-test.nix;
+  switchTest = runTest {
+    imports = [ ./switch-test.nix ];
+    _module.args.part = "services";
+  };
+  switchTest-basics = runTest {
+    imports = [ ./switch-test.nix ];
+    _module.args.part = "basics";
+  };
+  switchTest-units = runTest {
+    imports = [ ./switch-test.nix ];
+    _module.args.part = "units";
+  };
+  switchTest-user = runTest {
+    imports = [ ./switch-test.nix ];
+    _module.args.part = "user";
+  };
   sx = runTest ./sx.nix;
   sympa = runTest ./sympa.nix;
   syncthing = runTest ./syncthing/main.nix;
diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index b81d84086f2e..db96ce42d35b 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -1,7 +1,24 @@
-# Test configuration switching.
-{ lib, pkgs, ... }:
+# Test configuration switching. Split into parts because every
+# specialisation is a full NixOS evaluation held in memory at once.
+{
+  lib,
+  pkgs,
+  part,
+  ...
+}:
 
 let
+  parts = [
+    "basics"
+    "services"
+    "units"
+    "user"
+  ];
+  forPart =
+    name:
+    assert lib.assertOneOf "switch-test part" part parts;
+    lib.optionalAttrs (part == name);
+  scriptForPart = name: lib.optionalString (part == name);
 
   # Simple service that can either be socket-activated or that will
   # listen on port 1234 if not socket-activated.
@@ -58,7 +75,7 @@ let
 
 in
 {
-  name = "switch-test";
+  name = "switch-test-${part}";
   meta = with pkgs.lib.maintainers; {
     maintainers = [
       gleber
@@ -84,733 +101,742 @@ in
         # Test that no boot loader still switches, e.g. in the ISO
         boot.loader.grub.enable = false;
 
-        specialisation = rec {
-          brokenInitInterface.configuration.config.system.systemBuilderCommands = ''
-            echo "systemd 0" > $out/init-interface-version
-          '';
+        specialisation =
+          forPart "basics" rec {
+            brokenInitInterface.configuration.config.system.systemBuilderCommands = ''
+              echo "systemd 0" > $out/init-interface-version
+            '';
 
-          modifiedSystemConf.configuration.systemd.settings.Manager = {
-            DefaultEnvironment = "XXX_SYSTEM=foo";
-          };
+            modifiedSystemConf.configuration.systemd.settings.Manager = {
+              DefaultEnvironment = "XXX_SYSTEM=foo";
+            };
 
-          addedMount.configuration.virtualisation.fileSystems."/test" = {
-            device = "tmpfs";
-            fsType = "tmpfs";
-          };
+            addedMount.configuration.virtualisation.fileSystems."/test" = {
+              device = "tmpfs";
+              fsType = "tmpfs";
+            };
 
-          addedMountOptsModified.configuration = {
-            imports = [ addedMount.configuration ];
-            virtualisation.fileSystems."/test".options = [ "x-test" ];
-          };
+            addedMountOptsModified.configuration = {
+              imports = [ addedMount.configuration ];
+              virtualisation.fileSystems."/test".options = [ "x-test" ];
+            };
 
-          addedMountDevModified.configuration = {
-            imports = [ addedMountOptsModified.configuration ];
-            virtualisation.fileSystems."/test".device = lib.mkForce "ramfs";
-          };
+            addedMountDevModified.configuration = {
+              imports = [ addedMountOptsModified.configuration ];
+              virtualisation.fileSystems."/test".device = lib.mkForce "ramfs";
+            };
 
-          storeMountModified.configuration = {
-            virtualisation.fileSystems."/".device = lib.mkForce "auto";
-          };
+            storeMountModified.configuration = {
+              virtualisation.fileSystems."/".device = lib.mkForce "auto";
+            };
 
-          automount.configuration = {
-            virtualisation.fileSystems."/testauto" = {
-              device = "tmpfs";
-              fsType = "tmpfs";
-              options = [ "x-systemd.automount" ];
+            automount.configuration = {
+              virtualisation.fileSystems."/testauto" = {
+                device = "tmpfs";
+                fsType = "tmpfs";
+                options = [ "x-systemd.automount" ];
+              };
             };
-          };
 
-          swap.configuration.swapDevices = lib.mkVMOverride [
-            {
-              device = "/swapfile";
-              size = 1;
-            }
-          ];
-
-          simpleService.configuration = {
-            systemd.services.test = {
-              wantedBy = [ "multi-user.target" ];
-              serviceConfig = {
-                Type = "oneshot";
-                RemainAfterExit = true;
-                ExecStart = "${pkgs.coreutils}/bin/true";
-                ExecReload = "${pkgs.coreutils}/bin/true";
+            swap.configuration.swapDevices = lib.mkVMOverride [
+              {
+                device = "/swapfile";
+                size = 1;
+              }
+            ];
+
+          }
+          // forPart "services" rec {
+            simpleService.configuration = {
+              systemd.services.test = {
+                wantedBy = [ "multi-user.target" ];
+                serviceConfig = {
+                  Type = "oneshot";
+                  RemainAfterExit = true;
+                  ExecStart = "${pkgs.coreutils}/bin/true";
+                  ExecReload = "${pkgs.coreutils}/bin/true";
+                };
               };
             };
-          };
 
-          simpleServiceSeparateActivationScript.configuration = {
-            system.activatable = false;
-            systemd.services.test = {
-              wantedBy = [ "multi-user.target" ];
-              serviceConfig = {
-                Type = "oneshot";
-                RemainAfterExit = true;
-                ExecStart = "${pkgs.coreutils}/bin/true";
-                ExecReload = "${pkgs.coreutils}/bin/true";
+            simpleServiceSeparateActivationScript.configuration = {
+              system.activatable = false;
+              systemd.services.test = {
+                wantedBy = [ "multi-user.target" ];
+                serviceConfig = {
+                  Type = "oneshot";
+                  RemainAfterExit = true;
+                  ExecStart = "${pkgs.coreutils}/bin/true";
+                  ExecReload = "${pkgs.coreutils}/bin/true";
+                };
               };
             };
-          };
 
-          simpleServiceDifferentDescription.configuration = {
-            imports = [ simpleService.configuration ];
-            systemd.services.test.description = "Test unit";
-          };
+            simpleServiceDifferentDescription.configuration = {
+              imports = [ simpleService.configuration ];
+              systemd.services.test.description = "Test unit";
+            };
 
-          simpleServiceModified.configuration = {
-            imports = [ simpleService.configuration ];
-            systemd.services.test.serviceConfig.X-Test = true;
-          };
+            simpleServiceModified.configuration = {
+              imports = [ simpleService.configuration ];
+              systemd.services.test.serviceConfig.X-Test = true;
+            };
 
-          simpleServiceNostop.configuration = {
-            imports = [ simpleService.configuration ];
-            systemd.services.test.stopIfChanged = false;
-          };
+            simpleServiceNostop.configuration = {
+              imports = [ simpleService.configuration ];
+              systemd.services.test.stopIfChanged = false;
+            };
 
-          simpleServiceReload.configuration = {
-            imports = [ simpleService.configuration ];
-            systemd.services.test = {
-              reloadIfChanged = true;
-              serviceConfig.ExecReload = "${pkgs.coreutils}/bin/true";
+            simpleServiceReload.configuration = {
+              imports = [ simpleService.configuration ];
+              systemd.services.test = {
+                reloadIfChanged = true;
+                serviceConfig.ExecReload = "${pkgs.coreutils}/bin/true";
+              };
             };
-          };
 
-          simpleServiceNorestart.configuration = {
-            imports = [ simpleService.configuration ];
-            systemd.services.test.restartIfChanged = false;
-          };
+            simpleServiceNorestart.configuration = {
+              imports = [ simpleService.configuration ];
+              systemd.services.test.restartIfChanged = false;
+            };
 
-          simpleServiceFailing.configuration = {
-            imports = [ simpleServiceModified.configuration ];
-            systemd.services.test.serviceConfig.ExecStart = lib.mkForce "${pkgs.coreutils}/bin/false";
-          };
+            simpleServiceFailing.configuration = {
+              imports = [ simpleServiceModified.configuration ];
+              systemd.services.test.serviceConfig.ExecStart = lib.mkForce "${pkgs.coreutils}/bin/false";
+            };
 
-          autorestartService.configuration = {
-            # A service that immediately goes into restarting (but without failing)
-            systemd.services.autorestart = {
-              wantedBy = [ "multi-user.target" ];
-              serviceConfig = {
-                Type = "simple";
-                Restart = "always";
-                RestartSec = "20y"; # Should be long enough
-                ExecStart = "${pkgs.coreutils}/bin/true";
+            autorestartService.configuration = {
+              # A service that immediately goes into restarting (but without failing)
+              systemd.services.autorestart = {
+                wantedBy = [ "multi-user.target" ];
+                serviceConfig = {
+                  Type = "simple";
+                  Restart = "always";
+                  RestartSec = "20y"; # Should be long enough
+                  ExecStart = "${pkgs.coreutils}/bin/true";
+                };
               };
             };
-          };
 
-          autorestartServiceFailing.configuration = {
-            imports = [ autorestartService.configuration ];
-            systemd.services.autorestart.serviceConfig = {
-              ExecStart = lib.mkForce "${pkgs.coreutils}/bin/false";
+            autorestartServiceFailing.configuration = {
+              imports = [ autorestartService.configuration ];
+              systemd.services.autorestart.serviceConfig = {
+                ExecStart = lib.mkForce "${pkgs.coreutils}/bin/false";
+              };
             };
-          };
 
-          simpleServiceWithExtraSection.configuration = {
-            imports = [ simpleServiceNostop.configuration ];
-            systemd.packages = [
-              (pkgs.writeTextFile {
-                name = "systemd-extra-section";
-                destination = "/etc/systemd/system/test.service";
-                text = ''
-                  [X-Test]
-                  X-Test-Value=a
-                '';
-              })
-            ];
-          };
+            simpleServiceWithExtraSection.configuration = {
+              imports = [ simpleServiceNostop.configuration ];
+              systemd.packages = [
+                (pkgs.writeTextFile {
+                  name = "systemd-extra-section";
+                  destination = "/etc/systemd/system/test.service";
+                  text = ''
+                    [X-Test]
+                    X-Test-Value=a
+                  '';
+                })
+              ];
+            };
 
-          simpleServiceWithExtraSectionOtherName.configuration = {
-            imports = [ simpleServiceNostop.configuration ];
-            systemd.packages = [
-              (pkgs.writeTextFile {
-                name = "systemd-extra-section";
-                destination = "/etc/systemd/system/test.service";
-                text = ''
-                  [X-Test2]
-                  X-Test-Value=a
-                '';
-              })
-            ];
-          };
+            simpleServiceWithExtraSectionOtherName.configuration = {
+              imports = [ simpleServiceNostop.configuration ];
+              systemd.packages = [
+                (pkgs.writeTextFile {
+                  name = "systemd-extra-section";
+                  destination = "/etc/systemd/system/test.service";
+                  text = ''
+                    [X-Test2]
+                    X-Test-Value=a
+                  '';
+                })
+              ];
+            };
 
-          simpleServiceWithInstallSection.configuration = {
-            imports = [ simpleServiceNostop.configuration ];
-            systemd.packages = [
-              (pkgs.writeTextFile {
-                name = "systemd-extra-section";
-                destination = "/etc/systemd/system/test.service";
-                text = ''
-                  [Install]
-                  WantedBy=multi-user.target
-                '';
-              })
-            ];
-          };
+            simpleServiceWithInstallSection.configuration = {
+              imports = [ simpleServiceNostop.configuration ];
+              systemd.packages = [
+                (pkgs.writeTextFile {
+                  name = "systemd-extra-section";
+                  destination = "/etc/systemd/system/test.service";
+                  text = ''
+                    [Install]
+                    WantedBy=multi-user.target
+                  '';
+                })
+              ];
+            };
 
-          simpleServiceWithExtraKey.configuration = {
-            imports = [ simpleServiceNostop.configuration ];
-            systemd.services.test.serviceConfig."X-Test" = "test";
-          };
+            simpleServiceWithExtraKey.configuration = {
+              imports = [ simpleServiceNostop.configuration ];
+              systemd.services.test.serviceConfig."X-Test" = "test";
+            };
 
-          simpleServiceWithExtraKeyOtherValue.configuration = {
-            imports = [ simpleServiceNostop.configuration ];
-            systemd.services.test.serviceConfig."X-Test" = "test2";
-          };
+            simpleServiceWithExtraKeyOtherValue.configuration = {
+              imports = [ simpleServiceNostop.configuration ];
+              systemd.services.test.serviceConfig."X-Test" = "test2";
+            };
 
-          simpleServiceWithExtraKeyOtherName.configuration = {
-            imports = [ simpleServiceNostop.configuration ];
-            systemd.services.test.serviceConfig."X-Test2" = "test";
-          };
+            simpleServiceWithExtraKeyOtherName.configuration = {
+              imports = [ simpleServiceNostop.configuration ];
+              systemd.services.test.serviceConfig."X-Test2" = "test";
+            };
 
-          simpleServiceReloadTrigger.configuration = {
-            imports = [ simpleServiceNostop.configuration ];
-            systemd.services.test.reloadTriggers = [ "/dev/null" ];
-          };
+            simpleServiceReloadTrigger.configuration = {
+              imports = [ simpleServiceNostop.configuration ];
+              systemd.services.test.reloadTriggers = [ "/dev/null" ];
+            };
 
-          simpleServiceReloadTriggerModified.configuration = {
-            imports = [ simpleServiceNostop.configuration ];
-            systemd.services.test.reloadTriggers = [ "/dev/zero" ];
-          };
+            simpleServiceReloadTriggerModified.configuration = {
+              imports = [ simpleServiceNostop.configuration ];
+              systemd.services.test.reloadTriggers = [ "/dev/zero" ];
+            };
 
-          simpleServiceReloadTriggerModifiedAndSomethingElse.configuration = {
-            imports = [ simpleServiceNostop.configuration ];
-            systemd.services.test = {
-              reloadTriggers = [ "/dev/zero" ];
-              serviceConfig."X-Test" = "test";
+            simpleServiceReloadTriggerModifiedAndSomethingElse.configuration = {
+              imports = [ simpleServiceNostop.configuration ];
+              systemd.services.test = {
+                reloadTriggers = [ "/dev/zero" ];
+                serviceConfig."X-Test" = "test";
+              };
             };
-          };
 
-          simpleServiceReloadTriggerModifiedSomethingElse.configuration = {
-            imports = [ simpleServiceNostop.configuration ];
-            systemd.services.test.serviceConfig."X-Test" = "test";
-          };
+            simpleServiceReloadTriggerModifiedSomethingElse.configuration = {
+              imports = [ simpleServiceNostop.configuration ];
+              systemd.services.test.serviceConfig."X-Test" = "test";
+            };
 
-          unitWithBackslash.configuration = {
-            systemd.services."escaped\\x2ddash" = {
-              wantedBy = [ "multi-user.target" ];
-              serviceConfig = {
-                Type = "oneshot";
-                RemainAfterExit = true;
-                ExecStart = "${pkgs.coreutils}/bin/true";
-                ExecReload = "${pkgs.coreutils}/bin/true";
+            unitWithBackslash.configuration = {
+              systemd.services."escaped\\x2ddash" = {
+                wantedBy = [ "multi-user.target" ];
+                serviceConfig = {
+                  Type = "oneshot";
+                  RemainAfterExit = true;
+                  ExecStart = "${pkgs.coreutils}/bin/true";
+                  ExecReload = "${pkgs.coreutils}/bin/true";
+                };
               };
             };
-          };
 
-          unitWithBackslashModified.configuration = {
-            imports = [ unitWithBackslash.configuration ];
-            systemd.services."escaped\\x2ddash".serviceConfig.X-Test = "test";
-          };
+            unitWithBackslashModified.configuration = {
+              imports = [ unitWithBackslash.configuration ];
+              systemd.services."escaped\\x2ddash".serviceConfig.X-Test = "test";
+            };
 
-          unitWithMultilineValue.configuration = {
-            systemd.services.test.serviceConfig.ExecStart = ''
-              ${pkgs.coreutils}/bin/true \
-              # ignored
-              ; ignored
-                blah blah
-            '';
-          };
+            unitWithMultilineValue.configuration = {
+              systemd.services.test.serviceConfig.ExecStart = ''
+                ${pkgs.coreutils}/bin/true \
+                # ignored
+                ; ignored
+                  blah blah
+              '';
+            };
 
-          unitStartingWithDash.configuration = {
-            systemd.services."-" = {
-              wantedBy = [ "multi-user.target" ];
-              serviceConfig = {
-                Type = "oneshot";
-                RemainAfterExit = true;
-                ExecStart = "${pkgs.coreutils}/bin/true";
+            unitStartingWithDash.configuration = {
+              systemd.services."-" = {
+                wantedBy = [ "multi-user.target" ];
+                serviceConfig = {
+                  Type = "oneshot";
+                  RemainAfterExit = true;
+                  ExecStart = "${pkgs.coreutils}/bin/true";
+                };
               };
             };
-          };
 
-          unitStartingWithDashModified.configuration = {
-            imports = [ unitStartingWithDash.configuration ];
-            systemd.services."-" = {
-              reloadIfChanged = true;
-              serviceConfig.ExecReload = "${pkgs.coreutils}/bin/true";
+            unitStartingWithDashModified.configuration = {
+              imports = [ unitStartingWithDash.configuration ];
+              systemd.services."-" = {
+                reloadIfChanged = true;
+                serviceConfig.ExecReload = "${pkgs.coreutils}/bin/true";
+              };
             };
-          };
 
-          unitWithRequirement.configuration = {
-            systemd.services.required-service = {
-              wantedBy = [ "multi-user.target" ];
-              serviceConfig = {
-                Type = "oneshot";
-                RemainAfterExit = true;
-                ExecStart = "${pkgs.coreutils}/bin/true";
-                ExecReload = "${pkgs.coreutils}/bin/true";
+            unitWithRequirement.configuration = {
+              systemd.services.required-service = {
+                wantedBy = [ "multi-user.target" ];
+                serviceConfig = {
+                  Type = "oneshot";
+                  RemainAfterExit = true;
+                  ExecStart = "${pkgs.coreutils}/bin/true";
+                  ExecReload = "${pkgs.coreutils}/bin/true";
+                };
+              };
+              systemd.services.test-service = {
+                wantedBy = [ "multi-user.target" ];
+                requires = [ "required-service.service" ];
+                serviceConfig = {
+                  Type = "oneshot";
+                  RemainAfterExit = true;
+                  ExecStart = "${pkgs.coreutils}/bin/true";
+                  ExecReload = "${pkgs.coreutils}/bin/true";
+                };
               };
             };
-            systemd.services.test-service = {
-              wantedBy = [ "multi-user.target" ];
-              requires = [ "required-service.service" ];
-              serviceConfig = {
+
+            unitWithRequirementModified.configuration = {
+              imports = [ unitWithRequirement.configuration ];
+              systemd.services.required-service.serviceConfig.X-Test = "test";
+              systemd.services.test-service.reloadTriggers = [ "test" ];
+            };
+
+            unitWithRequirementModifiedNostart.configuration = {
+              imports = [ unitWithRequirement.configuration ];
+              systemd.services.test-service.unitConfig.RefuseManualStart = true;
+            };
+
+            unitWithTemplate.configuration = {
+              systemd.services."instantiated@".serviceConfig = {
                 Type = "oneshot";
                 RemainAfterExit = true;
                 ExecStart = "${pkgs.coreutils}/bin/true";
                 ExecReload = "${pkgs.coreutils}/bin/true";
               };
+              systemd.services."instantiated@one" = {
+                wantedBy = [ "multi-user.target" ];
+                overrideStrategy = "asDropin";
+              };
+              systemd.services."instantiated@two" = {
+                wantedBy = [ "multi-user.target" ];
+                overrideStrategy = "asDropin";
+              };
             };
-          };
 
-          unitWithRequirementModified.configuration = {
-            imports = [ unitWithRequirement.configuration ];
-            systemd.services.required-service.serviceConfig.X-Test = "test";
-            systemd.services.test-service.reloadTriggers = [ "test" ];
-          };
+            unitWithTemplateModified.configuration = {
+              imports = [ unitWithTemplate.configuration ];
+              systemd.services."instantiated@".serviceConfig.X-Test = "test";
+            };
 
-          unitWithRequirementModifiedNostart.configuration = {
-            imports = [ unitWithRequirement.configuration ];
-            systemd.services.test-service.unitConfig.RefuseManualStart = true;
-          };
+            restart-and-reload-by-activation-script.configuration = {
+              systemd.services = rec {
+                simple-service = {
+                  # No wantedBy so we can check if the activation script restart triggers them
+                  serviceConfig = {
+                    Type = "oneshot";
+                    RemainAfterExit = true;
+                    ExecStart = "${pkgs.coreutils}/bin/true";
+                    ExecReload = "${pkgs.coreutils}/bin/true";
+                  };
+                };
+                "templated-simple-service@" = simple-service;
+                "templated-simple-service@instance".overrideStrategy = "asDropin";
 
-          unitWithTemplate.configuration = {
-            systemd.services."instantiated@".serviceConfig = {
-              Type = "oneshot";
-              RemainAfterExit = true;
-              ExecStart = "${pkgs.coreutils}/bin/true";
-              ExecReload = "${pkgs.coreutils}/bin/true";
-            };
-            systemd.services."instantiated@one" = {
-              wantedBy = [ "multi-user.target" ];
-              overrideStrategy = "asDropin";
-            };
-            systemd.services."instantiated@two" = {
-              wantedBy = [ "multi-user.target" ];
-              overrideStrategy = "asDropin";
-            };
-          };
+                simple-restart-service = simple-service // {
+                  stopIfChanged = false;
+                };
+                "templated-simple-restart-service@" = simple-restart-service;
+                "templated-simple-restart-service@instance".overrideStrategy = "asDropin";
 
-          unitWithTemplateModified.configuration = {
-            imports = [ unitWithTemplate.configuration ];
-            systemd.services."instantiated@".serviceConfig.X-Test = "test";
-          };
+                simple-reload-service = simple-service // {
+                  reloadIfChanged = true;
+                };
+                "templated-simple-reload-service@" = simple-reload-service;
+                "templated-simple-reload-service@instance".overrideStrategy = "asDropin";
 
-          restart-and-reload-by-activation-script.configuration = {
-            systemd.services = rec {
-              simple-service = {
-                # No wantedBy so we can check if the activation script restart triggers them
-                serviceConfig = {
-                  Type = "oneshot";
-                  RemainAfterExit = true;
-                  ExecStart = "${pkgs.coreutils}/bin/true";
-                  ExecReload = "${pkgs.coreutils}/bin/true";
+                no-restart-service = simple-service // {
+                  restartIfChanged = false;
                 };
-              };
-              "templated-simple-service@" = simple-service;
-              "templated-simple-service@instance".overrideStrategy = "asDropin";
+                "templated-no-restart-service@" = no-restart-service;
+                "templated-no-restart-service@instance".overrideStrategy = "asDropin";
 
-              simple-restart-service = simple-service // {
-                stopIfChanged = false;
-              };
-              "templated-simple-restart-service@" = simple-restart-service;
-              "templated-simple-restart-service@instance".overrideStrategy = "asDropin";
+                reload-triggers = simple-service // {
+                  wantedBy = [ "multi-user.target" ];
+                };
+                "templated-reload-triggers@" = simple-service;
+                "templated-reload-triggers@instance" = {
+                  overrideStrategy = "asDropin";
+                  wantedBy = [ "multi-user.target" ];
+                };
 
-              simple-reload-service = simple-service // {
-                reloadIfChanged = true;
-              };
-              "templated-simple-reload-service@" = simple-reload-service;
-              "templated-simple-reload-service@instance".overrideStrategy = "asDropin";
+                reload-triggers-and-restart-by-as = simple-service;
+                "templated-reload-triggers-and-restart-by-as@" = reload-triggers-and-restart-by-as;
+                "templated-reload-triggers-and-restart-by-as@instance".overrideStrategy = "asDropin";
 
-              no-restart-service = simple-service // {
-                restartIfChanged = false;
+                reload-triggers-and-restart = simple-service // {
+                  stopIfChanged = false; # easier to check for this
+                  wantedBy = [ "multi-user.target" ];
+                };
+                "templated-reload-triggers-and-restart@" = simple-service;
+                "templated-reload-triggers-and-restart@instance" = {
+                  overrideStrategy = "asDropin";
+                  stopIfChanged = false; # easier to check for this
+                  wantedBy = [ "multi-user.target" ];
+                };
               };
-              "templated-no-restart-service@" = no-restart-service;
-              "templated-no-restart-service@instance".overrideStrategy = "asDropin";
 
-              reload-triggers = simple-service // {
-                wantedBy = [ "multi-user.target" ];
+              system.activationScripts.restart-and-reload-test = {
+                supportsDryActivation = true;
+                deps = [ ];
+                text = ''
+                  if [ "$NIXOS_ACTION" = dry-activate ]; then
+                    f=/run/nixos/dry-activation-restart-list
+                    g=/run/nixos/dry-activation-reload-list
+                  else
+                    f=/run/nixos/activation-restart-list
+                    g=/run/nixos/activation-reload-list
+                  fi
+                  cat <<EOF >> "$f"
+                  simple-service.service
+                  simple-restart-service.service
+                  simple-reload-service.service
+                  no-restart-service.service
+                  reload-triggers-and-restart-by-as.service
+                  templated-simple-service@instance.service
+                  templated-simple-restart-service@instance.service
+                  templated-simple-reload-service@instance.service
+                  templated-no-restart-service@instance.service
+                  templated-reload-triggers-and-restart-by-as@instance.service
+                  EOF
+
+                  cat <<EOF >> "$g"
+                  reload-triggers.service
+                  reload-triggers-and-restart-by-as.service
+                  reload-triggers-and-restart.service
+                  templated-reload-triggers@instance.service
+                  templated-reload-triggers-and-restart-by-as@instance.service
+                  templated-reload-triggers-and-restart@instance.service
+                  EOF
+                '';
               };
-              "templated-reload-triggers@" = simple-service;
-              "templated-reload-triggers@instance" = {
+            };
+
+            restart-and-reload-by-activation-script-modified.configuration = {
+              imports = [ restart-and-reload-by-activation-script.configuration ];
+              systemd.services.reload-triggers-and-restart.serviceConfig.X-Modified = "test";
+              systemd.services."templated-reload-triggers-and-restart@instance" = {
                 overrideStrategy = "asDropin";
-                wantedBy = [ "multi-user.target" ];
+                serviceConfig.X-Modified = "test";
               };
+            };
 
-              reload-triggers-and-restart-by-as = simple-service;
-              "templated-reload-triggers-and-restart-by-as@" = reload-triggers-and-restart-by-as;
-              "templated-reload-triggers-and-restart-by-as@instance".overrideStrategy = "asDropin";
-
-              reload-triggers-and-restart = simple-service // {
-                stopIfChanged = false; # easier to check for this
-                wantedBy = [ "multi-user.target" ];
+          }
+          // forPart "units" rec {
+            simple-socket.configuration = {
+              systemd.services.socket-activated = {
+                description = "A socket-activated service";
+                stopIfChanged = lib.mkDefault false;
+                serviceConfig = {
+                  ExecStart = socketTest;
+                  ExecReload = "${pkgs.coreutils}/bin/true";
+                };
               };
-              "templated-reload-triggers-and-restart@" = simple-service;
-              "templated-reload-triggers-and-restart@instance" = {
-                overrideStrategy = "asDropin";
-                stopIfChanged = false; # easier to check for this
-                wantedBy = [ "multi-user.target" ];
+              systemd.sockets.socket-activated = {
+                wantedBy = [ "sockets.target" ];
+                listenStreams = [ "/run/test.sock" ];
+                socketConfig.SocketMode = lib.mkDefault "0777";
               };
             };
 
-            system.activationScripts.restart-and-reload-test = {
-              supportsDryActivation = true;
-              deps = [ ];
-              text = ''
-                if [ "$NIXOS_ACTION" = dry-activate ]; then
-                  f=/run/nixos/dry-activation-restart-list
-                  g=/run/nixos/dry-activation-reload-list
-                else
-                  f=/run/nixos/activation-restart-list
-                  g=/run/nixos/activation-reload-list
-                fi
-                cat <<EOF >> "$f"
-                simple-service.service
-                simple-restart-service.service
-                simple-reload-service.service
-                no-restart-service.service
-                reload-triggers-and-restart-by-as.service
-                templated-simple-service@instance.service
-                templated-simple-restart-service@instance.service
-                templated-simple-reload-service@instance.service
-                templated-no-restart-service@instance.service
-                templated-reload-triggers-and-restart-by-as@instance.service
-                EOF
-
-                cat <<EOF >> "$g"
-                reload-triggers.service
-                reload-triggers-and-restart-by-as.service
-                reload-triggers-and-restart.service
-                templated-reload-triggers@instance.service
-                templated-reload-triggers-and-restart-by-as@instance.service
-                templated-reload-triggers-and-restart@instance.service
-                EOF
-              '';
+            simple-socket-service-modified.configuration = {
+              imports = [ simple-socket.configuration ];
+              systemd.services.socket-activated.serviceConfig.X-Test = "test";
             };
-          };
 
-          restart-and-reload-by-activation-script-modified.configuration = {
-            imports = [ restart-and-reload-by-activation-script.configuration ];
-            systemd.services.reload-triggers-and-restart.serviceConfig.X-Modified = "test";
-            systemd.services."templated-reload-triggers-and-restart@instance" = {
-              overrideStrategy = "asDropin";
-              serviceConfig.X-Modified = "test";
+            simple-socket-stop-if-changed.configuration = {
+              imports = [ simple-socket.configuration ];
+              systemd.services.socket-activated.stopIfChanged = true;
             };
-          };
 
-          simple-socket.configuration = {
-            systemd.services.socket-activated = {
-              description = "A socket-activated service";
-              stopIfChanged = lib.mkDefault false;
-              serviceConfig = {
-                ExecStart = socketTest;
-                ExecReload = "${pkgs.coreutils}/bin/true";
+            simple-socket-stop-if-changed-and-reloadtrigger.configuration = {
+              imports = [ simple-socket.configuration ];
+              systemd.services.socket-activated = {
+                stopIfChanged = true;
+                reloadTriggers = [ "test" ];
               };
             };
-            systemd.sockets.socket-activated = {
-              wantedBy = [ "sockets.target" ];
-              listenStreams = [ "/run/test.sock" ];
-              socketConfig.SocketMode = lib.mkDefault "0777";
-            };
-          };
-
-          simple-socket-service-modified.configuration = {
-            imports = [ simple-socket.configuration ];
-            systemd.services.socket-activated.serviceConfig.X-Test = "test";
-          };
-
-          simple-socket-stop-if-changed.configuration = {
-            imports = [ simple-socket.configuration ];
-            systemd.services.socket-activated.stopIfChanged = true;
-          };
 
-          simple-socket-stop-if-changed-and-reloadtrigger.configuration = {
-            imports = [ simple-socket.configuration ];
-            systemd.services.socket-activated = {
-              stopIfChanged = true;
-              reloadTriggers = [ "test" ];
+            accept-socket.configuration = {
+              systemd.sockets.accept-socket = {
+                wantedBy = [ "sockets.target" ];
+                listenStreams = [ "/run/accept-test.sock" ];
+                socketConfig = {
+                  Accept = "yes";
+                  SocketMode = "0777";
+                };
+              };
+              systemd.services."accept-socket@" = {
+                description = "A per-connection socket-activated service";
+                serviceConfig.ExecStart = acceptSocketTest;
+              };
             };
-          };
 
-          accept-socket.configuration = {
-            systemd.sockets.accept-socket = {
-              wantedBy = [ "sockets.target" ];
-              listenStreams = [ "/run/accept-test.sock" ];
-              socketConfig = {
-                Accept = "yes";
-                SocketMode = "0777";
-              };
+            accept-socket-service-modified.configuration = {
+              imports = [ accept-socket.configuration ];
+              systemd.services."accept-socket@".serviceConfig.X-Test = "test";
             };
-            systemd.services."accept-socket@" = {
-              description = "A per-connection socket-activated service";
-              serviceConfig.ExecStart = acceptSocketTest;
+
+            socket-activated-without-socket.configuration = {
+              imports = [ simple-socket.configuration ];
+              systemd.sockets.socket-activated.enable = false;
+              systemd.services.socket-activated.wantedBy = [ "multi-user.target" ];
             };
-          };
 
-          accept-socket-service-modified.configuration = {
-            imports = [ accept-socket.configuration ];
-            systemd.services."accept-socket@".serviceConfig.X-Test = "test";
-          };
+            mount.configuration = {
+              systemd.mounts = [
+                {
+                  description = "Testmount";
+                  what = "tmpfs";
+                  type = "tmpfs";
+                  where = "/testmount";
+                  options = "size=1M";
+                  wantedBy = [ "local-fs.target" ];
+                }
+              ];
+            };
 
-          socket-activated-without-socket.configuration = {
-            imports = [ simple-socket.configuration ];
-            systemd.sockets.socket-activated.enable = false;
-            systemd.services.socket-activated.wantedBy = [ "multi-user.target" ];
-          };
+            mountOptionsModified.configuration = {
+              systemd.mounts = [
+                {
+                  description = "Testmount";
+                  what = "tmpfs";
+                  type = "tmpfs";
+                  where = "/testmount";
+                  options = "size=10M";
+                  wantedBy = [ "local-fs.target" ];
+                }
+              ];
+            };
 
-          mount.configuration = {
-            systemd.mounts = [
-              {
-                description = "Testmount";
-                what = "tmpfs";
-                type = "tmpfs";
-                where = "/testmount";
-                options = "size=1M";
-                wantedBy = [ "local-fs.target" ];
-              }
-            ];
-          };
+            mountModified.configuration = {
+              systemd.mounts = [
+                {
+                  description = "Testmount";
+                  what = "ramfs";
+                  type = "ramfs";
+                  where = "/testmount";
+                  options = "size=10M";
+                  wantedBy = [ "local-fs.target" ];
+                }
+              ];
+            };
 
-          mountOptionsModified.configuration = {
-            systemd.mounts = [
-              {
-                description = "Testmount";
-                what = "tmpfs";
-                type = "tmpfs";
-                where = "/testmount";
-                options = "size=10M";
-                wantedBy = [ "local-fs.target" ];
-              }
-            ];
-          };
+            timer.configuration = {
+              systemd.timers.test-timer = {
+                wantedBy = [ "timers.target" ];
+                timerConfig.OnCalendar = "@1395716396"; # chosen by fair dice roll
+              };
+              systemd.services.test-timer = {
+                serviceConfig = {
+                  Type = "oneshot";
+                  ExecStart = "${pkgs.coreutils}/bin/true";
+                };
+              };
+            };
 
-          mountModified.configuration = {
-            systemd.mounts = [
-              {
-                description = "Testmount";
-                what = "ramfs";
-                type = "ramfs";
-                where = "/testmount";
-                options = "size=10M";
-                wantedBy = [ "local-fs.target" ];
-              }
-            ];
-          };
+            timerModified.configuration = {
+              imports = [ timer.configuration ];
+              systemd.timers.test-timer.timerConfig.OnCalendar = lib.mkForce "Fri 2012-11-23 16:00:00";
+            };
 
-          timer.configuration = {
-            systemd.timers.test-timer = {
-              wantedBy = [ "timers.target" ];
-              timerConfig.OnCalendar = "@1395716396"; # chosen by fair dice roll
+            hybridSleepModified.configuration = {
+              systemd.targets.hybrid-sleep.unitConfig.X-Test = true;
             };
-            systemd.services.test-timer = {
-              serviceConfig = {
-                Type = "oneshot";
-                ExecStart = "${pkgs.coreutils}/bin/true";
+
+            target.configuration = {
+              systemd.targets.test-target.wantedBy = [ "multi-user.target" ];
+              # We use this service to figure out whether the target was modified.
+              # This is the only way because targets are filtered and therefore not
+              # printed when they are started/stopped.
+              systemd.services.test-service = {
+                bindsTo = [ "test-target.target" ];
+                serviceConfig.ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
               };
             };
-          };
 
-          timerModified.configuration = {
-            imports = [ timer.configuration ];
-            systemd.timers.test-timer.timerConfig.OnCalendar = lib.mkForce "Fri 2012-11-23 16:00:00";
-          };
+            targetModified.configuration = {
+              imports = [ target.configuration ];
+              systemd.targets.test-target.unitConfig.X-Test = true;
+            };
 
-          hybridSleepModified.configuration = {
-            systemd.targets.hybrid-sleep.unitConfig.X-Test = true;
-          };
+            targetModifiedStopOnReconfig.configuration = {
+              imports = [ target.configuration ];
+              systemd.targets.test-target.unitConfig.X-StopOnReconfiguration = true;
+            };
 
-          target.configuration = {
-            systemd.targets.test-target.wantedBy = [ "multi-user.target" ];
-            # We use this service to figure out whether the target was modified.
-            # This is the only way because targets are filtered and therefore not
-            # printed when they are started/stopped.
-            systemd.services.test-service = {
-              bindsTo = [ "test-target.target" ];
-              serviceConfig.ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
+            path.configuration = {
+              systemd.paths.test-watch = {
+                wantedBy = [ "paths.target" ];
+                pathConfig.PathExists = "/testpath";
+              };
+              systemd.services.test-watch = {
+                serviceConfig = {
+                  Type = "oneshot";
+                  RemainAfterExit = true;
+                  ExecStart = "${pkgs.coreutils}/bin/touch /testpath-modified";
+                };
+              };
             };
-          };
 
-          targetModified.configuration = {
-            imports = [ target.configuration ];
-            systemd.targets.test-target.unitConfig.X-Test = true;
-          };
+            pathModified.configuration = {
+              imports = [ path.configuration ];
+              systemd.paths.test-watch.pathConfig.PathExists = lib.mkForce "/testpath2";
+            };
 
-          targetModifiedStopOnReconfig.configuration = {
-            imports = [ target.configuration ];
-            systemd.targets.test-target.unitConfig.X-StopOnReconfiguration = true;
-          };
+            slice.configuration = {
+              systemd.slices.testslice.sliceConfig.MemoryMax = "1"; # don't allow memory allocation
+              systemd.services.testservice = {
+                serviceConfig = {
+                  Type = "oneshot";
+                  RemainAfterExit = true;
+                  ExecStart = "${pkgs.coreutils}/bin/true";
+                  Slice = "testslice.slice";
+                };
+              };
+            };
 
-          path.configuration = {
-            systemd.paths.test-watch = {
-              wantedBy = [ "paths.target" ];
-              pathConfig.PathExists = "/testpath";
+            sliceModified.configuration = {
+              imports = [ slice.configuration ];
+              systemd.slices.testslice.sliceConfig.MemoryMax = lib.mkForce null;
             };
-            systemd.services.test-watch = {
-              serviceConfig = {
-                Type = "oneshot";
-                RemainAfterExit = true;
-                ExecStart = "${pkgs.coreutils}/bin/touch /testpath-modified";
+
+            dbusReload.configuration =
+              { config, ... }:
+              let
+                dbusService =
+                  {
+                    "dbus" = "dbus";
+                    "broker" = "dbus-broker";
+                  }
+                  .${config.services.dbus.implementation};
+              in
+              {
+                # We want to make sure that stc catches this as a reload,
+                # not a restart.
+                systemd.services.${dbusService}.restartTriggers = [
+                  (pkgs.writeText "dbus-reload-dummy" "dbus reload dummy")
+                ];
               };
-            };
-          };
 
-          pathModified.configuration = {
-            imports = [ path.configuration ];
-            systemd.paths.test-watch.pathConfig.PathExists = lib.mkForce "/testpath2";
-          };
+            generators.configuration =
+              { lib, pkgs, ... }:
+              {
+                systemd.generators.simple-generator = pkgs.writeShellScript "simple-generator" ''
+                  ${lib.getExe' pkgs.coreutils "cat"} >$1/simple-generated.service <<EOF
+                  [Service]
+                  ExecStart=${lib.getExe' pkgs.coreutils "sleep"} infinity
+                  EOF
+                '';
+              };
 
-          slice.configuration = {
-            systemd.slices.testslice.sliceConfig.MemoryMax = "1"; # don't allow memory allocation
-            systemd.services.testservice = {
-              serviceConfig = {
-                Type = "oneshot";
-                RemainAfterExit = true;
-                ExecStart = "${pkgs.coreutils}/bin/true";
-                Slice = "testslice.slice";
+          }
+          // forPart "user" rec {
+            simpleUserService.configuration = {
+              systemd.user.services.usertest = {
+                wantedBy = [ "default.target" ];
+                serviceConfig = {
+                  Type = "oneshot";
+                  RemainAfterExit = true;
+                  ExecStart = "${pkgs.coreutils}/bin/true";
+                  ExecReload = "${pkgs.coreutils}/bin/true";
+                };
               };
             };
-          };
-
-          sliceModified.configuration = {
-            imports = [ slice.configuration ];
-            systemd.slices.testslice.sliceConfig.MemoryMax = lib.mkForce null;
-          };
 
-          dbusReload.configuration =
-            { config, ... }:
-            let
-              dbusService =
-                {
-                  "dbus" = "dbus";
-                  "broker" = "dbus-broker";
-                }
-                .${config.services.dbus.implementation};
-            in
-            {
-              # We want to make sure that stc catches this as a reload,
-              # not a restart.
-              systemd.services.${dbusService}.restartTriggers = [
-                (pkgs.writeText "dbus-reload-dummy" "dbus reload dummy")
-              ];
+            simpleUserServiceModified.configuration = {
+              imports = [ simpleUserService.configuration ];
+              systemd.user.services.usertest.serviceConfig.X-Test = "1";
             };
 
-          generators.configuration =
-            { lib, pkgs, ... }:
-            {
-              systemd.generators.simple-generator = pkgs.writeShellScript "simple-generator" ''
-                ${lib.getExe' pkgs.coreutils "cat"} >$1/simple-generated.service <<EOF
-                [Service]
-                ExecStart=${lib.getExe' pkgs.coreutils "sleep"} infinity
-                EOF
-              '';
+            simpleUserServiceNostop.configuration = {
+              imports = [ simpleUserService.configuration ];
+              systemd.user.services.usertest.stopIfChanged = false;
             };
 
-          simpleUserService.configuration = {
-            systemd.user.services.usertest = {
-              wantedBy = [ "default.target" ];
-              serviceConfig = {
-                Type = "oneshot";
-                RemainAfterExit = true;
-                ExecStart = "${pkgs.coreutils}/bin/true";
-                ExecReload = "${pkgs.coreutils}/bin/true";
+            simpleUserServiceReload.configuration = {
+              imports = [ simpleUserService.configuration ];
+              systemd.user.services.usertest = {
+                reloadIfChanged = true;
+                serviceConfig.X-Test = "1";
               };
             };
-          };
 
-          simpleUserServiceModified.configuration = {
-            imports = [ simpleUserService.configuration ];
-            systemd.user.services.usertest.serviceConfig.X-Test = "1";
-          };
-
-          simpleUserServiceNostop.configuration = {
-            imports = [ simpleUserService.configuration ];
-            systemd.user.services.usertest.stopIfChanged = false;
-          };
-
-          simpleUserServiceReload.configuration = {
-            imports = [ simpleUserService.configuration ];
-            systemd.user.services.usertest = {
-              reloadIfChanged = true;
-              serviceConfig.X-Test = "1";
+            simpleUserServiceReloadTrigger.configuration = {
+              imports = [ simpleUserService.configuration ];
+              systemd.user.services.usertest.reloadTriggers = [ "/dev/null" ];
             };
-          };
 
-          simpleUserServiceReloadTrigger.configuration = {
-            imports = [ simpleUserService.configuration ];
-            systemd.user.services.usertest.reloadTriggers = [ "/dev/null" ];
-          };
-
-          simpleUserServiceFailing.configuration = {
-            imports = [ simpleUserService.configuration ];
-            systemd.user.services.usertest.serviceConfig.ExecStart = lib.mkForce "${pkgs.coreutils}/bin/false";
-          };
+            simpleUserServiceFailing.configuration = {
+              imports = [ simpleUserService.configuration ];
+              systemd.user.services.usertest.serviceConfig.ExecStart = lib.mkForce "${pkgs.coreutils}/bin/false";
+            };
 
-          # A unit that NixOS defines while a copy already exists in
-          # ~/.config/systemd/user (e.g. home-manager). The home copy shadows
-          # /etc, so switch-to-configuration must leave it alone.
-          userServiceMigratedShadowed.configuration = {
-            systemd.user.services.migrated = {
-              wantedBy = [ "default.target" ];
-              serviceConfig = {
-                Type = "oneshot";
-                RemainAfterExit = true;
-                ExecStart = "${pkgs.runtimeShell} -c 'echo nixos > %t/migrated-owner'";
+            # A unit that NixOS defines while a copy already exists in
+            # ~/.config/systemd/user (e.g. home-manager). The home copy shadows
+            # /etc, so switch-to-configuration must leave it alone.
+            userServiceMigratedShadowed.configuration = {
+              systemd.user.services.migrated = {
+                wantedBy = [ "default.target" ];
+                serviceConfig = {
+                  Type = "oneshot";
+                  RemainAfterExit = true;
+                  ExecStart = "${pkgs.runtimeShell} -c 'echo nixos > %t/migrated-owner'";
+                };
               };
             };
-          };
 
-          # As above, but the per-user activation removes the home copy and
-          # stops the unit (mimicking home-manager/sd-switch dropping it).
-          # switch-to-configuration must then start the now-unmasked
-          # /etc/systemd/user copy in a second pass.
-          userServiceMigratedToNixos.configuration = {
-            imports = [ userServiceMigratedShadowed.configuration ];
-            system.userActivationScripts.fakeSdSwitch = ''
-              if [ -e "$HOME/.config/systemd/user/migrated.service" ]; then
-                rm -f "$HOME/.config/systemd/user/migrated.service"
-                rm -f "$HOME/.config/systemd/user/default.target.wants/migrated.service"
-                ${pkgs.systemd}/bin/systemctl --user daemon-reload
-                ${pkgs.systemd}/bin/systemctl --user stop migrated.service || true
-              fi
-            '';
-          };
+            # As above, but the per-user activation removes the home copy and
+            # stops the unit (mimicking home-manager/sd-switch dropping it).
+            # switch-to-configuration must then start the now-unmasked
+            # /etc/systemd/user copy in a second pass.
+            userServiceMigratedToNixos.configuration = {
+              imports = [ userServiceMigratedShadowed.configuration ];
+              system.userActivationScripts.fakeSdSwitch = ''
+                if [ -e "$HOME/.config/systemd/user/migrated.service" ]; then
+                  rm -f "$HOME/.config/systemd/user/migrated.service"
+                  rm -f "$HOME/.config/systemd/user/default.target.wants/migrated.service"
+                  ${pkgs.systemd}/bin/systemctl --user daemon-reload
+                  ${pkgs.systemd}/bin/systemctl --user stop migrated.service || true
+                fi
+              '';
+            };
 
-          # As above, but the previous manager leaves the unit running instead
-          # of stopping it. switch-to-configuration must restart it so the
-          # /etc definition takes effect.
-          userServiceMigratedToNixosNoStop.configuration = {
-            imports = [ userServiceMigratedShadowed.configuration ];
-            system.userActivationScripts.fakeSdSwitch = ''
-              if [ -e "$HOME/.config/systemd/user/migrated.service" ]; then
-                rm -f "$HOME/.config/systemd/user/migrated.service"
-                rm -f "$HOME/.config/systemd/user/default.target.wants/migrated.service"
-                ${pkgs.systemd}/bin/systemctl --user daemon-reload
-              fi
-            '';
-          };
+            # As above, but the previous manager leaves the unit running instead
+            # of stopping it. switch-to-configuration must restart it so the
+            # /etc definition takes effect.
+            userServiceMigratedToNixosNoStop.configuration = {
+              imports = [ userServiceMigratedShadowed.configuration ];
+              system.userActivationScripts.fakeSdSwitch = ''
+                if [ -e "$HOME/.config/systemd/user/migrated.service" ]; then
+                  rm -f "$HOME/.config/systemd/user/migrated.service"
+                  rm -f "$HOME/.config/systemd/user/default.target.wants/migrated.service"
+                  ${pkgs.systemd}/bin/systemctl --user daemon-reload
+                fi
+              '';
+            };
 
-          # As above, but with reloadIfChanged: pass 2 must reload, not
-          # restart.
-          userServiceMigratedToNixosReloadOnly.configuration = {
-            imports = [ userServiceMigratedToNixosNoStop.configuration ];
-            systemd.user.services.migrated = {
-              reloadIfChanged = true;
-              serviceConfig.ExecReload = "${pkgs.coreutils}/bin/true";
+            # As above, but with reloadIfChanged: pass 2 must reload, not
+            # restart.
+            userServiceMigratedToNixosReloadOnly.configuration = {
+              imports = [ userServiceMigratedToNixosNoStop.configuration ];
+              systemd.user.services.migrated = {
+                reloadIfChanged = true;
+                serviceConfig.ExecReload = "${pkgs.coreutils}/bin/true";
+              };
             };
-          };
 
-          # As above, but with restartIfChanged = false: pass 2 must skip it.
-          userServiceMigratedToNixosNoRestart.configuration = {
-            imports = [ userServiceMigratedToNixosNoStop.configuration ];
-            systemd.user.services.migrated.restartIfChanged = false;
-          };
+            # As above, but with restartIfChanged = false: pass 2 must skip it.
+            userServiceMigratedToNixosNoRestart.configuration = {
+              imports = [ userServiceMigratedToNixosNoStop.configuration ];
+              systemd.user.services.migrated.restartIfChanged = false;
+            };
 
-          no_inhibitors.configuration.system.switch.inhibitors = lib.mkForce { };
+          }
+          // forPart "basics" {
+            no_inhibitors.configuration.system.switch.inhibitors = lib.mkForce { };
 
-          inhibitors.configuration.system.switch.inhibitors = lib.mkForce {
-            foo = "bar";
-            quz = "bor";
-          };
+            inhibitors.configuration.system.switch.inhibitors = lib.mkForce {
+              foo = "bar";
+              quz = "bor";
+            };
 
-          inhibitors_changed.configuration.system.switch.inhibitors = lib.mkForce {
-            foo = "baz";
-            quz = "boz";
-          };
+            inhibitors_changed.configuration.system.switch.inhibitors = lib.mkForce {
+              foo = "baz";
+              quz = "boz";
+            };
 
-          inhibitors_new.configuration.system.switch.inhibitors = lib.mkForce {
-            foo = "bar";
-            qux = "baz";
+            inhibitors_new.configuration.system.switch.inhibitors = lib.mkForce {
+              foo = "bar";
+              qux = "baz";
+            };
           };
-        };
       };
 
     other = {
@@ -928,6 +954,8 @@ in
 
       boot_loader_text = "Warning: do not know how to make this configuration bootable; please enable a boot loader."
 
+    ''
+    + scriptForPart "basics" ''
       with subtest("pre-switch checks"):
           machine.succeed("${stderrRunner} ${otherSystem}/bin/switch-to-configuration check")
           out = switch_to_specialisation("${otherSystem}", "failingCheck", action="check", fail=True)
@@ -961,7 +989,7 @@ in
 
       with subtest("actions"):
           # boot action
-          out = switch_to_specialisation("${machine}", "simpleService", action="boot")
+          out = switch_to_specialisation("${machine}", "modifiedSystemConf", action="boot")
           assert_contains(out, boot_loader_text)
           assert_lacks(out, "activating the configuration...")  # good indicator of a system activation
 
@@ -1100,6 +1128,8 @@ in
           assert_lacks(out, "\nstarting the following units:")
           assert_lacks(out, "the following new units were started:")
 
+    ''
+    + scriptForPart "services" ''
       with subtest("services"):
           switch_to_specialisation("${machine}", "")
           # Nothing happens when nothing is changed
@@ -1561,6 +1591,10 @@ in
           }\n")
           assert_lacks(out, "\nwould start the following units:")
 
+    ''
+    + scriptForPart "units" ''
+      switch_to_specialisation("${machine}", "")
+
       with subtest("socket-activated services"):
           # Socket-activated services don't get started, just the socket
           machine.fail("[ -S /run/test.sock ]")
@@ -1834,6 +1868,10 @@ in
           # Assert switching to a different generation doesn't touch units created by generators
           machine.succeed("systemctl is-active simple-generated.service")
 
+    ''
+    + scriptForPart "user" ''
+      switch_to_specialisation("${machine}", "")
+
       with subtest("user services"):
           machine.wait_for_unit("user@1001.service")
           user_env = "XDG_RUNTIME_DIR=/run/user/1001"
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/package.nix b/pkgs/by-name/sw/switch-to-configuration-ng/package.nix
index ccb3409d7eea..a55924740b2e 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/package.nix
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/package.nix
@@ -30,7 +30,15 @@ rustPlatform.buildRustPackage {
     cargo clippy -- -Dwarnings
   '';
 
-  passthru.tests = { inherit (nixosTests) switchTest activation-template-dropin; };
+  passthru.tests = {
+    inherit (nixosTests)
+      switchTest
+      switchTest-basics
+      switchTest-units
+      switchTest-user
+      activation-template-dropin
+      ;
+  };
 
   meta = {
     description = "NixOS switch-to-configuration program";
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index b0e4d139e6af..b187c1d4b54e 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -806,6 +806,9 @@ stdenv.mkDerivation (finalAttrs: {
           fsck-systemd-stage-1
           hibernate-systemd-stage-1
           switchTest
+          switchTest-basics
+          switchTest-units
+          switchTest-user
           systemd
           systemd-analyze
           systemd-bpf
