From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/stirling-pdf: convert to modular service stirling-pdf.services.default
Date: Sun, 22 Mar 2026 13:53:26 +0000
Message-ID: <502210.patch.5b65ec4c62d8@nixpkgs.nixlore.dev>
In-Reply-To: <502210@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210/commits/5b65ec4c62d82fd0b658c5bbf7b830f47af8fa22
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../misc/documentation/modular-services.nix   |   2 +
 .../services/web-apps/stirling-pdf.nix        | 148 +++---------
 nixos/tests/all-tests.nix                     |   3 +-
 pkgs/by-name/st/stirling-pdf/package.nix      |  10 +
 pkgs/by-name/st/stirling-pdf/service.nix      | 213 ++++++++++++++++++
 pkgs/by-name/st/stirling-pdf/tests/basic.nix  |  17 ++
 .../by-name/st/stirling-pdf/tests/default.nix |   5 +
 .../by-name/st/stirling-pdf/tests/modular.nix |  29 +++
 8 files changed, 313 insertions(+), 114 deletions(-)
 create mode 100644 pkgs/by-name/st/stirling-pdf/service.nix
 create mode 100644 pkgs/by-name/st/stirling-pdf/tests/basic.nix
 create mode 100644 pkgs/by-name/st/stirling-pdf/tests/default.nix
 create mode 100644 pkgs/by-name/st/stirling-pdf/tests/modular.nix

diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
index 639e11ab6292..76226bb0afb4 100644
--- a/nixos/modules/misc/documentation/modular-services.nix
+++ b/nixos/modules/misc/documentation/modular-services.nix
@@ -28,6 +28,8 @@ let
       "<imports = [ pkgs.ktls-utils.services.default ]>" = fakeSubmodule pkgs.ktls-utils.services.default;
       "<imports = [ pkgs.php.services.default ]>" = fakeSubmodule pkgs.php.services.default;
       "<imports = [ pkgs.snid.services.default ]>" = fakeSubmodule pkgs.snid.services.default;
+      "<imports = [ pkgs.stirling-pdf.services.default ]>" =
+        fakeSubmodule pkgs.stirling-pdf.services.default;
       "<imports = [ pkgs.trailbase.services.default ]>" = fakeSubmodule pkgs.trailbase.services.default;
     };
   };
diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
index aa85f6bed77d..b6bfb6214efa 100644
--- a/nixos/modules/services/web-apps/stirling-pdf.nix
+++ b/nixos/modules/services/web-apps/stirling-pdf.nix
@@ -4,127 +4,51 @@
   pkgs,
   ...
 }:
-
 let
+  inherit (lib.strings)
+    splitString
+    ;
   cfg = config.services.stirling-pdf;
 in
 {
+  imports =
+    map
+      (
+        opt:
+        lib.mkAliasOptionModule
+          (
+            [
+              "services"
+              "stirling-pdf"
+            ]
+            ++ splitString "." opt
+          )
+          (
+            [
+              "system"
+              "services"
+              "stirling-pdf"
+              "stirling-pdf"
+            ]
+            ++ splitString "." opt
+          )
+      )
+      [
+        "package"
+        "environment"
+        "environmentFiles"
+        "finalPackage"
+        "systemd.stateDir"
+        "systemd.user"
+      ];
+
   options.services.stirling-pdf = {
     enable = lib.mkEnableOption "the stirling-pdf service";
-
-    package = lib.mkPackageOption pkgs "stirling-pdf" { };
-
-    environment = lib.mkOption {
-      type = lib.types.attrsOf (
-        lib.types.oneOf [
-          lib.types.str
-          lib.types.int
-          lib.types.bool
-        ]
-      );
-      default = { };
-      example = {
-        SERVER_PORT = 8080;
-        INSTALL_BOOK_AND_ADVANCED_HTML_OPS = true;
-      };
-      description = ''
-        Environment variables for the stirling-pdf app.
-        See <https://docs.stirlingpdf.com/Configuration/> for available options.
-      '';
-    };
-
-    environmentFiles = lib.mkOption {
-      type = lib.types.listOf lib.types.path;
-      default = [ ];
-      description = ''
-        Files containing additional environment variables to pass to Stirling PDF.
-        Secrets should be added in environmentFiles instead of environment.
-      '';
-    };
   };
 
   config = lib.mkIf cfg.enable {
-    systemd.services.stirling-pdf = {
-      environment = lib.mapAttrs (
-        _: v: if (builtins.isBool v) then (lib.boolToString v) else (toString v)
-      ) cfg.environment;
-
-      # following https://docs.stirlingpdf.com/Installation/Unix%20Installation
-      path =
-        with pkgs;
-        [
-          # `which` is used to test command availability
-          # See https://github.com/Stirling-Tools/Stirling-PDF/blob/main/app/core/src/main/java/stirling/software/SPDF/config/ExternalAppDepConfig.java#L262
-          which
-          unpaper
-          libreoffice
-          qpdf
-          ocrmypdf
-          poppler-utils
-          unoconv
-          pngquant
-          tesseract
-          (python3.withPackages (
-            p: with p; [
-              weasyprint
-              opencv-python-headless
-            ]
-          ))
-          ghostscript_headless
-        ]
-        ++ lib.optional (cfg.environment.INSTALL_BOOK_AND_ADVANCED_HTML_OPS or "false" == "true") calibre;
-
-      wantedBy = [ "multi-user.target" ];
-
-      serviceConfig = {
-        BindReadOnlyPaths = [ "${pkgs.tesseract}/share/tessdata:/usr/share/tessdata" ];
-        CacheDirectory = "stirling-pdf";
-        CacheDirectoryMode = "0700";
-        Environment = [
-          "HOME=%S/stirling-pdf"
-          # DynamicUser state/cache mounts are noexec; PDFium needs an executable native cache.
-          "JDK_JAVA_OPTIONS=-Djpdfium.native.cacheDir=%t/stirling-pdf/jpdfium"
-        ];
-        EnvironmentFile = cfg.environmentFiles;
-        ExecStart = lib.getExe cfg.package;
-        RuntimeDirectory = "stirling-pdf";
-        RuntimeDirectoryMode = "0700";
-        StateDirectory = "stirling-pdf";
-        StateDirectoryMode = "0700";
-        SuccessExitStatus = 143;
-        User = "stirling-pdf";
-        WorkingDirectory = "/var/lib/stirling-pdf";
-
-        # Hardening
-        CapabilityBoundingSet = "";
-        DynamicUser = true;
-        LockPersonality = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateTmp = true;
-        PrivateUsers = true;
-        ProcSubset = "pid";
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectProc = "invisible";
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-          "AF_UNIX"
-        ];
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @clock @setuid @chown"
-        ];
-        UMask = "0077";
-      };
+    system.services.stirling-pdf = {
+      imports = [ pkgs.stirling-pdf.services.default ];
     };
   };
 
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9cf09532a033..18e90311af52 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1734,8 +1734,7 @@ in
   static-web-server = runTest ./web-servers/static-web-server.nix;
   step-ca = handleTestOn [ "x86_64-linux" ] ./step-ca.nix { };
   steve = runTest ./steve;
-  stirling-pdf = runTest ./stirling-pdf.nix;
-  stirling-pdf-desktop = runTest ./stirling-pdf-desktop.nix;
+  stirling-pdf = recurseIntoAttrs pkgs.stirling-pdf.passthru.tests;
   stratis = handleTest ./stratis { };
   strichliste = runTest ./web-apps/strichliste.nix;
   strongswan-swanctl = runTest ./strongswan-swanctl.nix;
diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index 9d8d90b54425..1d46ffcd516a 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -29,6 +29,8 @@
   isDesktopVariant ? false,
   withAdditionalFeatures ? !isDesktopVariant,
   buildWithFrontend ? !isDesktopVariant,
+
+  callPackage,
 }:
 
 # you may only toggle this when building the server
@@ -262,6 +264,14 @@ stdenv.mkDerivation (finalAttrs: {
     // lib.optionalAttrs (!isDesktopVariant) {
       inherit (nixosTests) stirling-pdf;
     };
+    services.default = {
+      imports = [
+        # do what importApply does without duplicating tons of arguments
+        (lib.setDefaultModuleLocation ./service.nix (callPackage ./service.nix { }))
+      ];
+      stirling-pdf.package = lib.mkDefault finalAttrs.finalPackage;
+    };
+    tests = callPackage ./tests { };
   }
   // lib.optionalAttrs (!isDesktopVariant && withAdditionalFeatures) {
     # this being optional makes the auto-update PRs always put stirling-pdf in the title
diff --git a/pkgs/by-name/st/stirling-pdf/service.nix b/pkgs/by-name/st/stirling-pdf/service.nix
new file mode 100644
index 000000000000..ef03d9e9b075
--- /dev/null
+++ b/pkgs/by-name/st/stirling-pdf/service.nix
@@ -0,0 +1,213 @@
+# Non-module dependencies (`callPackage`)
+{
+  which,
+  unpaper,
+  libreoffice,
+  qpdf,
+  ocrmypdf,
+  poppler-utils,
+  unoconv,
+  pngquant,
+  tesseract,
+  python3,
+  ghostscript_headless,
+  imagemagick,
+  calibre,
+  runCommand,
+  makeBinaryWrapper,
+  ...
+}:
+
+{
+  config,
+  options,
+  lib,
+  ...
+}:
+let
+  cfg = config.stirling-pdf;
+in
+{
+  _class = "service";
+
+  options.stirling-pdf = {
+    package = lib.mkOption {
+      description = "Package to use for stirling-pdf";
+      defaultText = "The stirling-pdf package that provided this module.";
+      type = lib.types.package;
+    };
+
+    environment = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.oneOf [
+          lib.types.str
+          lib.types.int
+        ]
+      );
+      default = { };
+      example = {
+        SERVER_PORT = 8080;
+        INSTALL_BOOK_AND_ADVANCED_HTML_OPS = "true";
+      };
+      description = ''
+        Environment variables for the stirling-pdf app.
+        See <https://github.com/Stirling-Tools/Stirling-PDF#customisation> for available options.
+      '';
+    };
+
+    environmentFiles = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
+      default = [ ];
+      description = ''
+        Files containing additional environment variables to pass to Stirling PDF.
+        Secrets should be added in environmentFiles instead of environment.
+      '';
+    };
+
+    finalPackage = lib.mkOption {
+      type = lib.types.package;
+      readOnly = true;
+      description = "The finalPackage used by the service, constructed from `package`.";
+    };
+  }
+  // lib.optionalAttrs (options ? systemd) {
+    systemd.stateDir = lib.mkOption {
+      type = lib.types.nonEmptyStr;
+      default = "stirling-pdf";
+      example = "stirling-pdf";
+      description = "Name of the systemd state directory.";
+    };
+
+    systemd.user = lib.mkOption {
+      type = lib.types.nonEmptyStr;
+      default = "stirling-pdf";
+      example = "stirling-pdf";
+      description = "Name of the systemd user.";
+    };
+  };
+
+  config = lib.mkMerge [
+    {
+      stirling-pdf.finalPackage =
+        let
+          # following https://docs.stirlingpdf.com/Installation/Unix%20Installation
+          path = lib.makeBinPath (
+            [
+              # `which` is used to test command availability
+              # See https://github.com/Stirling-Tools/Stirling-PDF/blob/main/app/core/src/main/java/stirling/software/SPDF/config/ExternalAppDepConfig.java#L262
+              which
+              unpaper
+              libreoffice
+              qpdf
+              ocrmypdf
+              poppler-utils
+              unoconv # TODO package and move to unoserver https://github.com/NixOS/nixpkgs/pull/380655#issuecomment-2692128291
+              pngquant
+              tesseract
+              (python3.withPackages (
+                p: with p; [
+                  weasyprint
+                  opencv-python-headless
+                ]
+              ))
+              ghostscript_headless
+              imagemagick
+            ]
+            ++ lib.optional (cfg.environment.INSTALL_BOOK_AND_ADVANCED_HTML_OPS or "false" == "true") calibre
+          );
+        in
+        runCommand "stirling-pdf"
+          {
+            nativeBuildInputs = [ makeBinaryWrapper ];
+            inherit (cfg.package) meta;
+          }
+          ''
+            makeWrapper \
+              "${lib.getExe cfg.package}" "$out/bin/${cfg.package.meta.mainProgram}" \
+              --prefix PATH : ${path} \
+              ${
+                lib.concatMapAttrsStringSep " " (name: value: "--set ${name} ${toString value}") cfg.environment
+              } \
+              ${lib.pipe cfg.environmentFiles [
+                (builtins.map (name: "--run '. ${name}'"))
+                (lib.concatStringsSep "\n")
+              ]}
+          '';
+      process.argv = [
+        (lib.getExe cfg.finalPackage)
+      ];
+    }
+    # TODO
+    # deplyoment targets
+    # - nixos systemd service
+    # - oci containers w/ nimi
+    # - nix run w/ nimi
+    # - systemd user service
+    #   - home manager service
+    # - sysm service
+    # - nod service
+    #   - For this service I don't know if it makes sense (too heavy and libreoffice drv can work on android?)
+    # - nix-darwin service
+    #   - For this I honestly don't care because I can't get access to free macos to improve their situation
+    #   - For this service I don't know if it makes sense (libreoffice drv can work on macos?)
+    # - systemd-nspawn containers
+    #
+    # - secret management for all above scenarios
+    (lib.optionalAttrs (options ? systemd) {
+      systemd.service = {
+        wantedBy = [ "multi-user.target" ];
+
+        serviceConfig = {
+          # NOTE: from redlib pr, to make it use process.argv?
+          # also systemd.mainExecStart is an option
+          ExecStart = lib.mkBefore [ "" ];
+
+          BindReadOnlyPaths = [ "${tesseract}/share/tessdata:/usr/share/tessdata" ];
+
+          Environment = [ "HOME=%S/${cfg.systemd.stateDir}" ];
+          CacheDirectory = cfg.systemd.stateDir;
+          RuntimeDirectory = cfg.systemd.stateDir;
+          StateDirectory = cfg.systemd.stateDir;
+          WorkingDirectory = "%S/${cfg.systemd.stateDir}";
+
+          SuccessExitStatus = 143;
+          User = cfg.systemd.user;
+
+          # Hardening
+          CapabilityBoundingSet = "";
+          DynamicUser = true;
+          LockPersonality = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateUsers = true;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @clock @setuid @chown"
+          ];
+          UMask = "0077";
+        };
+      };
+    })
+  ];
+
+  meta.maintainers = with lib.maintainers; [
+    DCsunset
+    timhae
+  ];
+}
diff --git a/pkgs/by-name/st/stirling-pdf/tests/basic.nix b/pkgs/by-name/st/stirling-pdf/tests/basic.nix
new file mode 100644
index 000000000000..0e408c1054d2
--- /dev/null
+++ b/pkgs/by-name/st/stirling-pdf/tests/basic.nix
@@ -0,0 +1,17 @@
+{
+  name = "stirling-pdf starts";
+
+  nodes.machine =
+    { pkgs, lib, ... }:
+    {
+      # give more memory
+      virtualisation.memorySize = 2048;
+      services.stirling-pdf.enable = true;
+    };
+
+  testScript = ''
+    machine.wait_for_unit("default.target")
+    machine.wait_for_unit("stirling-pdf.service")
+    machine.wait_for_open_port(8080)
+  '';
+}
diff --git a/pkgs/by-name/st/stirling-pdf/tests/default.nix b/pkgs/by-name/st/stirling-pdf/tests/default.nix
new file mode 100644
index 000000000000..46f8cc098110
--- /dev/null
+++ b/pkgs/by-name/st/stirling-pdf/tests/default.nix
@@ -0,0 +1,5 @@
+{ pkgs }:
+{
+  basic = pkgs.testers.runNixOSTest ./basic.nix;
+  stirling-pdf-modular = pkgs.testers.runNixOSTest ./modular.nix;
+}
diff --git a/pkgs/by-name/st/stirling-pdf/tests/modular.nix b/pkgs/by-name/st/stirling-pdf/tests/modular.nix
new file mode 100644
index 000000000000..a213cfa93871
--- /dev/null
+++ b/pkgs/by-name/st/stirling-pdf/tests/modular.nix
@@ -0,0 +1,29 @@
+{
+  _class = "nixosTest";
+
+  name = "stirling-pdf-modular";
+
+  nodes.machine =
+    { pkgs, lib, ... }:
+    {
+      # give more memory for two instances
+      virtualisation.memorySize = 4096;
+      system.services.stirling-pdf-plain = pkgs.stirling-pdf.services.default;
+      system.services.stirling-pdf-custom = {
+        imports = [ pkgs.stirling-pdf.services.default ];
+        stirling-pdf = {
+          environment.SERVER_PORT = 8082;
+          systemd.stateDir = "stiring-pdf-custom";
+          systemd.user = "stiring-pdf-custom";
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("default.target")
+    machine.wait_for_unit("stirling-pdf-plain.service")
+    machine.wait_for_unit("stirling-pdf-custom.service")
+    machine.wait_for_open_port(8080)
+    machine.wait_for_open_port(8082)
+  '';
+}
