From: "BenRaz123" <ben.raz2008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware.printers: add ensureClasses option
Date: Tue, 15 Sep 2026 06:13:31 +0000
Message-ID: <563450.patch.16049472fec2@nixpkgs.nixlore.dev>
In-Reply-To: <563450@nixpkgs.nixlore.dev>
References: <563450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563450/commits/16049472fec2ed109e0856cb2cd61b0942bd4622
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this adds support to CUPS classes in a style similar to the
`hardware.printers.ensurePrinters` option.

Classes in CUPS are groups of printers made by the user, usually in
order to group similar printers. When a job is sent to a class, the job
is attempted at each member printer until it succeeds. Classes can be
thought of as 'logical printers', in that they can behave like printers,
despite being an abstraction solely created by the print server.

(cherry picked from commit b9a84647c1e9be40121d6f935fbb18cc48faac41)
---
 nixos/modules/hardware/printers.nix | 329 ++++++++++++++++++++++++++--
 1 file changed, 307 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
index 23f656579fe6..5a348665ae10 100644
--- a/nixos/modules/hardware/printers.nix
+++ b/nixos/modules/hardware/printers.nix
@@ -7,6 +7,20 @@
 let
   cfg = config.hardware.printers;
 
+  inherit (lib)
+    concatLines
+    escapeShellArg
+    mkOption
+    ;
+
+  inherit (lib.types)
+    attrsOf
+    listOf
+    nullOr
+    str
+    submodule
+    ;
+
   ensurePrinter =
     p:
     let
@@ -42,6 +56,68 @@ let
     description = "printable string without spaces, # and /";
   };
 
+  getPrinters =
+    class:
+    lib.uniqueStrings (
+      lib.concatLists (
+        lib.textClosureList (lib.mapAttrs (
+          _:
+          {
+            classes ? [ ],
+            printers ? [ ],
+            ...
+          }:
+          {
+            deps = classes;
+            text = printers;
+          }
+        ) cfg.ensureClasses) [ class ]
+      )
+    );
+
+  mkClass = name: ''
+    lpadmin -p _tmp -v file:/dev/null
+    lpadmin -p _tmp -c ${escapeShellArg name}
+    lpadmin -x _tmp
+  '';
+
+  populateClass =
+    name:
+    {
+      description ? null,
+      location ? null,
+      ...
+    }:
+    lib.concatStringsSep "\n" [
+      (lib.optionalString (location != null) ''
+        lpadmin -p ${escapeShellArg name} -L ${escapeShellArg location}
+      '')
+
+      (lib.optionalString (description != null) ''
+        lpadmin -p ${escapeShellArg name} -D ${escapeShellArg description}
+      '')
+    ];
+
+  addPrintersToClass =
+    className: class:
+    let
+      printers = getPrinters className;
+      addToClass = printer: ''
+        lpadmin -p ${escapeShellArg printer} -c ${escapeShellArg className}
+      '';
+    in
+    map addToClass printers;
+
+  enableClass = className: ''
+    cupsenable ${escapeShellArg className}
+    cupsaccept ${escapeShellArg className}
+  '';
+
+  # if CUPS is configured only to start when it's needed, we can kill the service
+  # once the printer setup is done. However, if stateless is configured then we
+  # can't shut down the servive without losing the printers (and classes) we
+  # *just* configured.
+  ultimatelyStopCups = with config.services.printing; startWhenNeeded && !stateless;
 in
 {
   options = {
@@ -53,6 +129,72 @@ in
           Ensures the named printer is the default CUPS printer / printer queue.
         '';
       };
+      ensureClasses = mkOption {
+        description = ''
+          Will ensure that the given CUPS classes are configured as declared.
+          Please note that it is possible for some users to temporarily override
+          these properties. If those changes conflict with this configuration,
+          the configuration will take precedence and override them at boot and
+          when a rebuild is applied. This configuration will not delete any
+          classes that have been removed from the list. In order to list classes
+          you can use {command}`lpstat -c`. It will list any classes without
+          members as having a member titled `unknown`. Print jobs to empty
+          classes will silently fail. In order to remove a class, run
+          {command}`lpadmin -x <class name>`. Classes can still be added
+          manually. For more on classes see
+          <https://www.cups.org/doc/admin.html#CLASSES>, or
+          {manpage}`lpadmin(8)`.
+        '';
+        type = attrsOf (submodule {
+          options = {
+            description = mkOption {
+              type = nullOr str;
+              description = "Optional human-readable description";
+              example = "Printers that support color printing";
+            };
+            location = mkOption {
+              type = nullOr str;
+              description = "Optional human-readable location";
+              example = "Workroom";
+            };
+            printers = mkOption {
+              type = listOf str;
+              default = [ ];
+              example = [
+                "BrotherHL_Workroom"
+                "EpsonColor_Basement"
+              ];
+              description = ''
+                A list of printers included in this class. Note that all
+                printers in this list must also be present in
+                config.hardware.printers.ensurePrinters. Specifying a symblic
+                name here that does not match any of those printers is
+                considered a hard error.
+
+                ::: {.warning}
+                Print jobs to this class will quietly fail if there are no
+                printers in this class. CUPS reports them as pending
+                :::
+              '';
+            };
+            classes = mkOption {
+              type = listOf str;
+              default = [ ];
+              description = ''
+                A list of classes to include in this class.
+
+                ::: {.note}
+                CUPS itself does not support nested classes. Any classes will
+                simply have all of their member printers added to this class
+                in a recursive manner. This is an abstraction that serves the
+                purpose of convenience and expressiveness, not a 1:1 mapping
+                on top of CUPS.
+                :::
+              '';
+            };
+          };
+        });
+      };
       ensurePrinters = lib.mkOption {
         description = ''
           Will regularly ensure that the given CUPS printers are configured as declared here.
@@ -130,29 +272,172 @@ in
     };
   };
 
-  config = lib.mkIf (cfg.ensurePrinters != [ ] && config.services.printing.enable) {
-    systemd.services.ensure-printers = {
-      description = "Ensure NixOS-configured CUPS printers";
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "cups.service" ];
-      after = [ "cups.service" ];
+  config.assertions = lib.mkIf config.services.printing.enable [
+    (
+      let
+        referencedClasses = lib.unique (
+          lib.flatten (
+            lib.mapAttrsToList (
+              _:
+              {
+                classes ? [ ],
+                ...
+              }:
+              classes
+            ) cfg.ensureClasses
+          )
+        );
+        definedClasses = lib.attrNames cfg.ensureClasses;
+        missingClasses = lib.subtractLists definedClasses referencedClasses;
+        getReferencingClasses =
+          missingClass:
+          (lib.mapAttrsToList (name: _: "`${name}`") (
+            lib.filterAttrs (
+              _:
+              {
+                classes ? [ ],
+                ...
+              }:
+              builtins.elem missingClass classes
+            ) cfg.ensureClasses
+          ));
+      in
+      {
+        assertion = missingClasses == [ ];
+        message = ''
+          One or more values of `config.hardware.printers.ensureClasses.<name>.classes`
+          contained values not present in `config.hardware.printers.ensureClasses`
+
+          Missing classes:
+          ${lib.concatMapStringsSep "\n" (
+            p: "  - `${p}` (included in class(es): ${lib.concatStringsSep ", " (getReferencingClasses p)})"
+          ) missingClasses}
+        '';
+      }
+    )
+
+    (
+      let
+        referencedPrinters = lib.unique (
+          lib.flatten (
+            lib.mapAttrsToList (
+              _:
+              {
+                printers ? [ ],
+                ...
+              }:
+              printers
+            ) cfg.ensureClasses
+          )
+        );
+        definedPrinters = lib.catAttrs "name" cfg.ensurePrinters;
+        missingPrinters = lib.subtractLists definedPrinters referencedPrinters;
+        getReferencingClasses =
+          missingPrinter:
+          (lib.mapAttrsToList (name: _: "`${name}`") (
+            lib.filterAttrs (
+              _:
+              {
+                printers ? [ ],
+                ...
+              }:
+              builtins.elem missingPrinter printers
+            ) cfg.ensureClasses
+          ));
+      in
+      {
+        assertion = missingPrinters == [ ];
+        message = ''
+          One or more values of `config.hardware.printers.ensureClasses.<name>.printers`
+          contained values not present in `config.hardware.printers.ensurePrinters`
+
+          Missing printers:
+          ${lib.concatMapStringsSep "\n" (
+            p: "  - `${p}` (included in class(es): ${lib.concatStringsSep ", " (getReferencingClasses p)})"
+          ) missingPrinters}
+        '';
+      }
+    )
+  ];
 
-      serviceConfig = {
-        Type = "oneshot";
-        RemainAfterExit = true;
+  config.systemd.services.ensure-printer-classes =
+    lib.mkIf (cfg.ensureClasses != { } && config.services.printing.enable)
+      {
+        description = "Ensure NixOS-configured CUPS classes";
+        wantedBy = [ "multi-user.target" ];
+        wants = [
+          "cups.service"
+        ];
+        after = [
+          "cups.service"
+          "ensure-printers.service"
+        ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
+        path = with pkgs; [ cups ];
+        script =
+          let
+            attrMap = fn: l: map fn (builtins.attrNames l);
+            classDefs = lib.pipe cfg.ensureClasses [
+              (attrMap mkClass)
+              concatLines
+            ];
+            classAdds = lib.pipe cfg.ensureClasses [
+              (lib.mapAttrsToList addPrintersToClass)
+              lib.flatten
+              concatLines
+            ];
+            populatedClasses = lib.pipe cfg.ensureClasses [
+              (lib.mapAttrsToList populateClass)
+              concatLines
+            ];
+            enables = lib.pipe cfg.ensureClasses [
+              (attrMap enableClass)
+              concatLines
+            ];
+          in
+          ''
+            #### CLASS DEFINITIONS ####
+            ${classDefs}
+
+            #### ADDING PRINTERS TO CLASSES ####
+            ${classAdds}
+
+            #### POPULATING CLASSES ####
+            ${populatedClasses}
+
+            #### ENABLING CLASSES ####
+            ${enables}
+
+            ${lib.optionalString ultimatelyStopCups "systemctl stop cups.service"}
+          '';
       };
 
-      script = lib.concatStringsSep "\n" [
-        (lib.concatMapStrings ensurePrinter cfg.ensurePrinters)
-        (lib.optionalString (cfg.ensureDefaultPrinter != null) (
-          ensureDefaultPrinter cfg.ensureDefaultPrinter
-        ))
-        # Note: if cupsd is "stateless" the service can't be stopped,
-        # otherwise the configuration will be wiped on the next start.
-        (lib.optionalString (
-          with config.services.printing; startWhenNeeded && !stateless
-        ) "systemctl stop cups.service")
-      ];
-    };
-  };
+  config.systemd.services.ensure-printers =
+    lib.mkIf (cfg.ensurePrinters != [ ] && config.services.printing.enable)
+      {
+        description = "Ensure NixOS-configured CUPS printers";
+        wantedBy = [ "multi-user.target" ];
+        wants = [ "cups.service" ];
+        after = [ "cups.service" ];
+
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
+
+        script = lib.concatStringsSep "\n" [
+          (lib.concatMapStrings ensurePrinter cfg.ensurePrinters)
+          (lib.optionalString (cfg.ensureDefaultPrinter != null) (
+            ensureDefaultPrinter cfg.ensureDefaultPrinter
+          ))
+          # Let ensure-printer-classes.service kill cups because it is called
+          # after this service.
+          (lib.optionalString (
+            ultimatelyStopCups && !(config.systemd.services ? ensure-printer-classes)
+          ) "systemctl stop cups.service")
+        ];
+      };
 }
