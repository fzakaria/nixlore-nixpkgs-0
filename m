From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-neb: drop
Date: Sun, 03 May 2026 10:57:37 +0000
Message-ID: <516079.patch.8fb6ba2a9463@nixpkgs.nixlore.dev>
In-Reply-To: <516079@nixpkgs.nixlore.dev>
References: <516079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516079/commits/8fb6ba2a9463d5631025b5c7a623b1492b3945f6
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on the vulnerable olm package and abandoned by the upstream.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 nixos/modules/module-list.nix                |  1 -
 nixos/modules/rename.nix                     |  7 ++
 nixos/modules/services/networking/go-neb.nix | 88 --------------------
 nixos/tests/all-tests.nix                    |  1 -
 nixos/tests/go-neb.nix                       | 54 ------------
 pkgs/by-name/go/go-neb/package.nix           | 41 ---------
 pkgs/top-level/aliases.nix                   |  1 +
 7 files changed, 8 insertions(+), 185 deletions(-)
 delete mode 100644 nixos/modules/services/networking/go-neb.nix
 delete mode 100644 nixos/tests/go-neb.nix
 delete mode 100644 pkgs/by-name/go/go-neb/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 74d4753a913b..a950b5c2b249 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1217,7 +1217,6 @@
   ./services/networking/gnunet.nix
   ./services/networking/go-autoconfig.nix
   ./services/networking/go-camo.nix
-  ./services/networking/go-neb.nix
   ./services/networking/go-shadowsocks2.nix
   ./services/networking/gobgpd.nix
   ./services/networking/godns.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 352cdf9b7f7f..e1ecc52b5765 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -221,6 +221,13 @@ in
       ]
       "The corresponding package was removed from nixpkgs, as it depended on qt5 webengine. A replacements based on tauri exist upstream, but requires non-trivial maintainance in nixpkgs to update."
     )
+    (mkRemovedOptionModule
+      [
+        "services"
+        "go-neb"
+      ]
+      "The go-neb module has been removed. Consider migrating to `matrix-hookshot` (`services.matrix-hookshot.enable`)."
+    )
     (mkRemovedOptionModule
       [
         "services"
diff --git a/nixos/modules/services/networking/go-neb.nix b/nixos/modules/services/networking/go-neb.nix
deleted file mode 100644
index ae0ce8147e62..000000000000
--- a/nixos/modules/services/networking/go-neb.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.go-neb;
-
-  settingsFormat = pkgs.formats.yaml { };
-  configFile = settingsFormat.generate "config.yaml" cfg.config;
-in
-{
-  options.services.go-neb = {
-    enable = lib.mkEnableOption "an extensible matrix bot written in Go";
-
-    bindAddress = lib.mkOption {
-      type = lib.types.str;
-      description = "Port (and optionally address) to listen on.";
-      default = ":4050";
-    };
-
-    secretFile = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
-      default = null;
-      example = "/run/keys/go-neb.env";
-      description = ''
-        Environment variables from this file will be interpolated into the
-        final config file using envsubst with this syntax: `$ENVIRONMENT`
-        or `''${VARIABLE}`.
-        The file should contain lines formatted as `SECRET_VAR=SECRET_VALUE`.
-        This is useful to avoid putting secrets into the nix store.
-      '';
-    };
-
-    baseUrl = lib.mkOption {
-      type = lib.types.str;
-      description = "Public-facing endpoint that can receive webhooks.";
-    };
-
-    config = lib.mkOption {
-      inherit (settingsFormat) type;
-      description = ''
-        Your {file}`config.yaml` as a Nix attribute set.
-        See [config.sample.yaml](https://github.com/matrix-org/go-neb/blob/master/config.sample.yaml)
-        for possible options.
-      '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.services.go-neb =
-      let
-        finalConfigFile = if cfg.secretFile == null then configFile else "/var/run/go-neb/config.yaml";
-      in
-      {
-        description = "Extensible matrix bot written in Go";
-        after = [ "network.target" ];
-        wantedBy = [ "multi-user.target" ];
-        environment = {
-          BASE_URL = cfg.baseUrl;
-          BIND_ADDRESS = cfg.bindAddress;
-          CONFIG_FILE = finalConfigFile;
-        };
-
-        serviceConfig = {
-          ExecStartPre = lib.optional (cfg.secretFile != null) (
-            "+"
-            + pkgs.writeShellScript "pre-start" ''
-              umask 077
-              export $(xargs < ${cfg.secretFile})
-              ${pkgs.envsubst}/bin/envsubst -i "${configFile}" > ${finalConfigFile}
-              chown go-neb ${finalConfigFile}
-            ''
-          );
-          RuntimeDirectory = "go-neb";
-          ExecStart = "${pkgs.go-neb}/bin/go-neb";
-          User = "go-neb";
-          DynamicUser = true;
-        };
-      };
-  };
-
-  meta.maintainers = with lib.maintainers; [
-    hexa
-    maralorn
-  ];
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b276d07786bc..0c74e8455d77 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -662,7 +662,6 @@ in
   go-camo = runTest ./go-camo.nix;
   go-csp-collector = runTest ./go-csp-collector.nix;
   go-httpbin = runTest ./go-httpbin.nix;
-  go-neb = runTest ./go-neb.nix;
   goatcounter = runTest ./goatcounter.nix;
   gobgpd = runTest ./gobgpd.nix;
   gocd-agent = runTest ./gocd-agent.nix;
diff --git a/nixos/tests/go-neb.nix b/nixos/tests/go-neb.nix
deleted file mode 100644
index 4aea2d436760..000000000000
--- a/nixos/tests/go-neb.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  pkgs,
-  ...
-}:
-{
-  name = "go-neb";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [
-      hexa
-      maralorn
-    ];
-  };
-
-  nodes = {
-    server = {
-      services.go-neb = {
-        enable = true;
-        baseUrl = "http://localhost";
-        secretFile = pkgs.writeText "secrets" "ACCESS_TOKEN=changeme";
-        config = {
-          clients = [
-            {
-              UserId = "@test:localhost";
-              AccessToken = "$ACCESS_TOKEN";
-              HomeServerUrl = "http://localhost";
-              Sync = false;
-              AutoJoinRooms = false;
-              DisplayName = "neverbeseen";
-            }
-          ];
-          services = [
-            {
-              ID = "wikipedia_service";
-              Type = "wikipedia";
-              UserID = "@test:localhost";
-              Config = { };
-            }
-          ];
-        };
-      };
-    };
-  };
-
-  testScript = ''
-    start_all()
-    server.wait_for_unit("go-neb.service")
-    server.wait_until_succeeds("curl -fL http://localhost:4050/services/hooks/d2lraXBlZGlhX3NlcnZpY2U")
-    server.succeed(
-        "journalctl -eu go-neb -o cat | grep -q service_id=wikipedia_service",
-        "grep -q changeme /var/run/go-neb/config.yaml",
-    )
-  '';
-
-}
diff --git a/pkgs/by-name/go/go-neb/package.nix b/pkgs/by-name/go/go-neb/package.nix
deleted file mode 100644
index fb95f4629cd4..000000000000
--- a/pkgs/by-name/go/go-neb/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-  olm,
-}:
-
-buildGoModule {
-  pname = "go-neb";
-  version = "unstable-2021-07-21";
-  src = fetchFromGitHub {
-    owner = "matrix-org";
-    repo = "go-neb";
-    rev = "8916c80f8ce1732f64b50f9251242ca189082e76";
-    sha256 = "sha256-kuH4vbvS4G1bczxUdY4bd4oL4pIZzuueUxdEp4xuzJM=";
-  };
-
-  subPackages = [ "." ];
-
-  buildInputs = [ olm ];
-
-  vendorHash = "sha256-5Vg7aUkqiFIQuxmsDOJjvXoeA5NjMoBoD0XBhC+o4GA=";
-
-  doCheck = false;
-
-  passthru.tests.go-neb = nixosTests.go-neb;
-
-  meta = {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Extensible matrix bot written in Go";
-    mainProgram = "go-neb";
-    homepage = "https://github.com/matrix-org/go-neb";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      hexa
-      maralorn
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2e8656dbd5d0..6e53d5cdc86a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -884,6 +884,7 @@ mapAliases {
   gns3Packages = throw "'gns3Packages' has been removed. Use 'gns3-gui' and 'gns3-server' instead."; # Added 2026-01-18
   gnu-cobol = throw "'gnu-cobol' has been renamed to/replaced by 'gnucobol'"; # Converted to throw 2025-10-27
   gnubik = throw "'gnubik' has been removed due to lack of maintenance upstream and its dependency on GTK 2"; # Added 2025-09-16
+  go-neb = throw "'go-neb' has been removed as it has been archived upstream, its developers consider 'matrix-hookshot' to be its spiritual successor"; # Added 2026-05-03
   go-thumbnailer = throw "'go-thumbnailer' has been renamed to/replaced by 'thud'"; # Converted to throw 2025-10-27
   go-upower-notify = throw "'go-upower-notify' has been renamed to/replaced by 'upower-notify'"; # Converted to throw 2025-10-27
   go_1_23 = throw "Go 1.23 is end-of-life and 'go_1_23' has been removed. Please use a newer Go toolchain."; # Added 2025-08-13
