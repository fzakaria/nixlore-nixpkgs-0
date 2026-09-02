From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Wed, 02 Sep 2026 03:05:29 +0000
Message-ID: <558981.patch.85e3dd1d485a@nixpkgs.nixlore.dev>
In-Reply-To: <558981@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981/commits/85e3dd1d485aa149371a81bd7055380cd19edf3b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of keeping multiple interdependent systemd units, it's both
cleaner and more stable to just keep all provisioning as a direct part
of the cups unit. This gets rid of all the machinery around whether or
not the unit was socket activated as well, as the provisioning scripts
now will lazily run whenever cups is activated.
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/hardware/printers.nix           | 208 ++++++------------
 nixos/tests/printing.nix                      |   8 +-
 3 files changed, 80 insertions(+), 138 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b606087ef9b4..9daab9d6805d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -160,6 +160,8 @@
 
 - A number of options for `services.llama-cpp` have been removed in favor of the structured [](#opt-services.llama-cpp.settings) option, attributes from which are used as arguments to `llama-server` executable, you can see all available options by running `llama-server --help`. Configuring model presets using Nix attribute set via `services.llama-cpp.modelsPreset` is no longer supported, please use `services.llama-cpp.settings.models-preset` with a path to an INI file containing desired options.
 
+- `ensure-printers.service` has been replaced with an `ExecStartPost` hook in `cups.service`. If you have made any manual modifications to this unit, you should move the modifications to `cups.service` instead.
+
 - The `NIX_XDG_DESKTOP_PORTAL_DIR` environment variable is no longer used in the `xdg-desktop-portal` package and is therefore no longer set in `xdg.portal` module.
   Instead the `XDG_DATA_DIRS` environment variable is used to find xdg-portals.
 
diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
index 059bf3024ddf..1d18a96fb1cd 100644
--- a/nixos/modules/hardware/printers.nix
+++ b/nixos/modules/hardware/printers.nix
@@ -26,12 +26,6 @@ let
   printerName = (lib.types.addCheck (lib.types.strMatching "[[:graph:]]+") noInvalidChars) // {
     description = "printable string without spaces, # and /";
   };
-
-  # if CUPS is configured only to start when it's needed, we can kill the service
-  # once the printer setup is done. However, if stateless is configured then we
-  # can't shut down the servive without losing the printers (and classes) we
-  # *just* configured.
-  ultimatelyStopCups = with config.services.printing; startWhenNeeded && !stateless;
 in
 {
   options = {
@@ -275,46 +269,9 @@ in
       )
     ];
 
-    systemd.services.ensure-printer-classes = lib.mkIf (cfg.ensureClasses != { }) {
-      description = "Ensure NixOS-configured CUPS classes";
-      wantedBy = [ "multi-user.target" ];
-      wants = [
-        "cups.service"
-      ];
-      after = [
-        "cups.service"
-        "ensure-printers.service"
-      ];
-      serviceConfig = {
-        Type = "oneshot";
-        RemainAfterExit = true;
-      };
-      path = with pkgs; [ cups ];
-      script =
+    systemd.services.cups = {
+      postStart =
         let
-          mkClass = name: ''
-            lpadmin -p _tmp -v file:/dev/null
-            lpadmin -p _tmp -c ${escapeShellArg name}
-            lpadmin -x _tmp
-          '';
-
-          populateClass =
-            name:
-            {
-              description ? null,
-              location ? null,
-              ...
-            }:
-            lib.concatStringsSep "\n" [
-              (lib.optionalString (location != null) ''
-                lpadmin -p ${escapeShellArg name} -L ${escapeShellArg location}
-              '')
-
-              (lib.optionalString (description != null) ''
-                lpadmin -p ${escapeShellArg name} -D ${escapeShellArg description}
-              '')
-            ];
-
           getPrinters =
             class:
             lib.uniqueStrings (
@@ -334,110 +291,91 @@ in
               )
             );
 
-          addPrintersToClass =
-            className: class:
+          classNames = builtins.attrNames cfg.ensureClasses;
+
+          lpadmin =
+            args:
             let
-              printers = getPrinters className;
-              addToClass = printer: ''
-                lpadmin -p ${escapeShellArg printer} -c ${escapeShellArg className}
-              '';
+              # -d, -p and -x are subcommands that must be specified at the start.
+              argsDpx = lib.intersectAttrs {
+                d = true;
+                p = true;
+                x = true;
+              } args;
+              argsWoDpx = lib.removeAttrs args [
+                "d"
+                "p"
+                "x"
+              ];
             in
-            map addToClass printers;
-
-          enableClass = className: ''
-            cupsenable ${escapeShellArg className}
-            cupsaccept ${escapeShellArg className}
-          '';
+            "lpadmin ${lib.cli.toCommandLineShellGNU { } argsDpx} ${
+              lib.cli.toCommandLineShellGNU { } argsWoDpx
+            }";
 
-          attrMap = fn: l: map fn (builtins.attrNames l);
-          classDefs = lib.pipe cfg.ensureClasses [
-            (attrMap mkClass)
-            concatLines
-          ];
-          classAdds = lib.pipe cfg.ensureClasses [
-            (lib.mapAttrsToList addPrintersToClass)
-            lib.flatten
-            concatLines
-          ];
-          populatedClasses = lib.pipe cfg.ensureClasses [
-            (lib.mapAttrsToList populateClass)
-            concatLines
-          ];
-          enables = lib.pipe cfg.ensureClasses [
-            (attrMap enableClass)
-            concatLines
-          ];
         in
         ''
+          #### ADDING PRINTERS ####
+          ${lib.concatMapStringsSep "\n" (
+            p:
+            lpadmin {
+              p = p.name;
+              v = p.deviceUri;
+              m = p.model;
+              L = p.location;
+              D = p.description;
+              o = lib.mapAttrsToList (name: value: "${name}=${value}") p.ppdOptions;
+              E = true;
+            }
+          ) cfg.ensurePrinters}
+
+          #### SETTING DEFAULT PRINTER ####
+          ${lib.optionalString (cfg.ensureDefaultPrinter != null) (lpadmin {
+            d = cfg.ensureDefaultPrinter;
+          })}
+
           #### CLASS DEFINITIONS ####
-          ${classDefs}
+          lpadmin -p _tmp -v file:/dev/null
+          ${lib.concatMapStringsSep "\n" (
+            className:
+            lpadmin {
+              p = "_tmp";
+              c = className;
+            }
+          ) classNames}
+          lpadmin -x _tmp
 
           #### ADDING PRINTERS TO CLASSES ####
-          ${classAdds}
+          ${lib.concatMapStringsSep "\n" (
+            className:
+            lib.concatMapStringsSep "\n" (
+              printer:
+              lpadmin {
+                p = printer;
+                c = className;
+              }
+            ) (getPrinters className)
+          ) classNames}
 
           #### POPULATING CLASSES ####
-          ${populatedClasses}
+          ${lib.concatStringsSep "\n" (
+            lib.mapAttrsToList (
+              className: class:
+              lpadmin {
+                p = className;
+                L = class.location;
+                D = class.description;
+              }
+            ) cfg.ensureClasses
+          )}
 
           #### ENABLING CLASSES ####
-          ${enables}
+          ${lib.concatMapStrings (className: ''
+            cupsenable ${escapeShellArg className}
+            cupsaccept ${escapeShellArg className}
+          '') classNames}
 
-          ${lib.optionalString ultimatelyStopCups "systemctl stop cups.service"}
+          echo "CUPS provisioning complete."
         '';
     };
-
-    systemd.services.ensure-printers = lib.mkIf (cfg.ensurePrinters != [ ]) {
-      description = "Ensure NixOS-configured CUPS printers";
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "cups.service" ];
-      after = [ "cups.service" ];
-
-      serviceConfig = {
-        Type = "oneshot";
-        RemainAfterExit = true;
-      };
-
-      script =
-        let
-          ensurePrinter =
-            p:
-            let
-              args = lib.cli.toCommandLineShellGNU { } (
-                {
-                  p = p.name;
-                  v = p.deviceUri;
-                  m = p.model;
-                }
-                // lib.optionalAttrs (p.location != null) {
-                  L = p.location;
-                }
-                // lib.optionalAttrs (p.description != null) {
-                  D = p.description;
-                }
-                // lib.optionalAttrs (p.ppdOptions != { }) {
-                  o = lib.mapAttrsToList (name: value: "${name}=${value}") p.ppdOptions;
-                }
-              );
-            in
-            ''
-              # shellcheck disable=SC2016
-              ${pkgs.cups}/bin/lpadmin ${args} -E
-            '';
-
-          ensureDefaultPrinter = name: ''
-            ${pkgs.cups}/bin/lpadmin -d '${name}'
-          '';
-        in
-        lib.concatStringsSep "\n" [
-          (lib.concatMapStrings ensurePrinter cfg.ensurePrinters)
-          (lib.optionalString (cfg.ensureDefaultPrinter != null) (
-            ensureDefaultPrinter cfg.ensureDefaultPrinter
-          ))
-          # Let ensure-printer-classes.service kill cups because it is called
-          # after this service.
-          (lib.optionalString (
-            ultimatelyStopCups && !(config.systemd.services ? ensure-printer-classes)
-          ) "systemctl stop cups.service")
-        ];
-    };
   };
 }
diff --git a/nixos/tests/printing.nix b/nixos/tests/printing.nix
index b5cfca5d110b..fbf761477885 100644
--- a/nixos/tests/printing.nix
+++ b/nixos/tests/printing.nix
@@ -67,12 +67,14 @@ in
 
     start_all()
 
-    with subtest("Make sure that cups is up on both sides and printers are set up"):
-        server.wait_for_unit("ensure-printers.service")
-        client.wait_for_unit("ensure-printers.service")
+    with subtest("Make sure that cups is up on both sides"):
+        server.wait_for_unit("cups.${if socket then "socket" else "service"}")
+        client.wait_for_unit("cups.${if socket then "socket" else "service"}")
 
     assert "scheduler is running" in client.succeed("lpstat -r")
 
+    client.wait_until_succeeds("journalctl -u cups.service --grep 'CUPS provisioning complete'")
+
     with subtest("UNIX socket is used for connections"):
         assert "/var/run/cups/cups.sock" in client.succeed("lpstat -H")
 
