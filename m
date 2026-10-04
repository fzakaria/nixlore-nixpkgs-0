From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hydra: 0-unstable-2026-09-09 -> 0-unstable-2026-10-04
Date: Sun, 04 Oct 2026 09:40:52 +0000
Message-ID: <570103.patch.692d5616358d@nixpkgs.nixlore.dev>
In-Reply-To: <570103@nixpkgs.nixlore.dev>
References: <570103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570103/commits/692d5616358d10acd40be2ec1b2073bdbe1af598
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/hydra/builder.nix  |  2 ++
 .../continuous-integration/hydra/default.nix  | 29 +++++++++++++++++--
 pkgs/by-name/hy/hydra-builder/package.nix     |  2 +-
 pkgs/by-name/hy/hydra-evaluator/package.nix   |  2 +-
 .../by-name/hy/hydra-queue-runner/package.nix |  2 +-
 pkgs/by-name/hy/hydra-ws/package.nix          |  2 +-
 pkgs/by-name/hy/hydra/package.nix             | 11 +++++--
 7 files changed, 41 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/hydra/builder.nix b/nixos/modules/services/continuous-integration/hydra/builder.nix
index 43720b5400cc..288b93e1d623 100644
--- a/nixos/modules/services/continuous-integration/hydra/builder.nix
+++ b/nixos/modules/services/continuous-integration/hydra/builder.nix
@@ -214,6 +214,8 @@ in
         Type = "notify";
         Restart = "always";
         RestartSec = "5s";
+        LimitNOFILE = 1024 * 1024; # the default of 1024 is low
+        ManagedOOMPreference = "avoid";
 
         ExecStart = lib.escapeShellArgs (
           [
diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 7485f134391b..bc6c55a9f69d 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -208,6 +208,18 @@ in
             default = 9283;
             description = "Port the WebSocket listener binds to.";
           };
+
+          unixSocket = lib.mkOption {
+            type = lib.types.nullOr lib.types.path;
+            default = null;
+            example = "/run/hydra-ws.sock";
+            description = ''
+              Listen on this Unix socket instead of `address`/`port`, e.g. behind a
+              reverse proxy. Set `SocketUser`, `SocketGroup` and `SocketMode` in
+              `systemd.sockets.hydra-ws.socketConfig` to control its ownership and
+              mode.
+            '';
+          };
         };
       };
 
@@ -606,6 +618,18 @@ in
             default = 50051;
             description = "Port the gRPC listener binds to.";
           };
+
+          unixSocket = lib.mkOption {
+            type = lib.types.nullOr lib.types.path;
+            default = null;
+            example = "/run/hydra-queue-runner-grpc.sock";
+            description = ''
+              Listen on this Unix socket instead of `address`/`port`, e.g. behind a
+              reverse proxy. Set `SocketUser`, `SocketGroup` and `SocketMode` in
+              `systemd.sockets.hydra-queue-runner-grpc.socketConfig` to control its
+              ownership and mode.
+            '';
+          };
         };
 
         rest = {
@@ -868,6 +892,7 @@ in
 
         # One gRPC stream per builder plus DB pool. 1024 is easily exhausted.
         LimitNOFILE = 65536;
+        ManagedOOMPreference = "avoid";
 
         ExecStart = lib.escapeShellArgs (
           [
@@ -952,7 +977,7 @@ in
       description = "Hydra queue runner gRPC socket";
       wantedBy = [ "sockets.target" ];
       socketConfig = {
-        ListenStream = "${queueRunnerCfg.grpc.address}:${toString queueRunnerCfg.grpc.port}";
+        ListenStream = lib.defaultTo "${queueRunnerCfg.grpc.address}:${toString queueRunnerCfg.grpc.port}" queueRunnerCfg.grpc.unixSocket;
         FileDescriptorName = "grpc";
         Service = "hydra-queue-runner.service";
       };
@@ -1030,7 +1055,7 @@ in
       description = "Hydra WebSocket socket";
       wantedBy = [ "sockets.target" ];
       socketConfig = {
-        ListenStream = "${cfg.ws.bind.address}:${toString cfg.ws.bind.port}";
+        ListenStream = lib.defaultTo "${cfg.ws.bind.address}:${toString cfg.ws.bind.port}" cfg.ws.bind.unixSocket;
         FileDescriptorName = "ws";
         Service = "hydra-ws.service";
       };
diff --git a/pkgs/by-name/hy/hydra-builder/package.nix b/pkgs/by-name/hy/hydra-builder/package.nix
index 5a49a63a6ad8..9897b79d8ddf 100644
--- a/pkgs/by-name/hy/hydra-builder/package.nix
+++ b/pkgs/by-name/hy/hydra-builder/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-ULaL4B00O0ApZbBkv7GtLZWAoJI/ZNFPr+0FWsNp3OE=";
+  cargoHash = "sha256-TYFxKCXxe5oCbmjWaaQM98VjInKBgVRr8Ygy+2LKUew=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-evaluator/package.nix b/pkgs/by-name/hy/hydra-evaluator/package.nix
index 71d1d13e1c58..41f22cb466bb 100644
--- a/pkgs/by-name/hy/hydra-evaluator/package.nix
+++ b/pkgs/by-name/hy/hydra-evaluator/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-ULaL4B00O0ApZbBkv7GtLZWAoJI/ZNFPr+0FWsNp3OE=";
+  cargoHash = "sha256-TYFxKCXxe5oCbmjWaaQM98VjInKBgVRr8Ygy+2LKUew=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-queue-runner/package.nix b/pkgs/by-name/hy/hydra-queue-runner/package.nix
index 36fb68e20acd..e9d3ce3bb95f 100644
--- a/pkgs/by-name/hy/hydra-queue-runner/package.nix
+++ b/pkgs/by-name/hy/hydra-queue-runner/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-ULaL4B00O0ApZbBkv7GtLZWAoJI/ZNFPr+0FWsNp3OE=";
+  cargoHash = "sha256-TYFxKCXxe5oCbmjWaaQM98VjInKBgVRr8Ygy+2LKUew=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-ws/package.nix b/pkgs/by-name/hy/hydra-ws/package.nix
index ac09d264f660..c9a6ceac22ed 100644
--- a/pkgs/by-name/hy/hydra-ws/package.nix
+++ b/pkgs/by-name/hy/hydra-ws/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-ULaL4B00O0ApZbBkv7GtLZWAoJI/ZNFPr+0FWsNp3OE=";
+  cargoHash = "sha256-TYFxKCXxe5oCbmjWaaQM98VjInKBgVRr8Ygy+2LKUew=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index ce297c9b7ea1..ec8343f60c20 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -45,13 +45,13 @@ let
   # Keep in sync with the nix input of https://github.com/NixOS/hydra/blob/master/flake.nix
   nixComponents = nixVersions.nixComponents_2_35;
 
-  version = "0-unstable-2026-09-09";
+  version = "0-unstable-2026-10-04";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "hydra";
-    rev = "1d1d8b1c6fdc08444a514f383b291228f19d72d8";
-    hash = "sha256-wbPw1mlCrZODGxWFSXkOjCtKRWYeZYcs/W24yay3tKM=";
+    rev = "588f42497842e9c0172067c8156f8d1b1ea691ff";
+    hash = "sha256-GifY4tTG00WPp8RZCFqv/quwuG9rxwuGmTyAUbAgEJ0=";
   };
 
   nix-perl = callPackage ./nix-perl.nix {
@@ -68,12 +68,14 @@ let
       ]
       ++ (with perlPackages; [
         AuthenSASL
+        CacheFastMmap
         CatalystActionREST
         CatalystAuthenticationStoreDBIxClass
         CatalystAuthenticationStoreLDAP
         CatalystDevel
         CatalystPluginAccessLog
         CatalystPluginAuthorizationRoles
+        CatalystPluginCache
         CatalystPluginCaptcha
         CatalystPluginPrometheusTiny
         CatalystPluginSessionStateCookie
@@ -86,8 +88,10 @@ let
         CatalystXRoleApplicator
         CatalystXScriptServerStarman
         CryptPassphrase
+        CryptJWT
         CryptPassphraseArgon2
         CryptRandPasswd
+        CryptURandom
         DataDump
         DateTime
         DBDPg
@@ -131,6 +135,7 @@ let
         TextTable
         URIdb
         UUIDURandom
+        WWWMechanize
         XMLSimple
         YAML
       ])
