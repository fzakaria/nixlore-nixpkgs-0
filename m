From: "Kruemmelspalter" <kruemmelspalter@kruemmelspalter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tuwunel: update config names to align with tuwunel 2.* config
Date: Thu, 10 Dec 2026 20:29:55 +0000
Message-ID: <600487.patch.b1178dd9164e@nixpkgs.nixlore.dev>
In-Reply-To: <600487@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487/commits/b1178dd9164e8fd981f8c471cd4bdbe1ce5715f6
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also warn and replace old config names so that existing configs do not break
see https://matrix-construct.github.io/tuwunel/configuration/examples.html for the new config options
---
 nixos/modules/services/matrix/tuwunel.nix | 87 +++++++++++++++++++----
 nixos/tests/matrix/tuwunel.nix            |  7 +-
 2 files changed, 79 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
index 6a17ac5f726d..478f92ea7bf3 100644
--- a/nixos/modules/services/matrix/tuwunel.nix
+++ b/nixos/modules/services/matrix/tuwunel.nix
@@ -10,7 +10,63 @@ let
   defaultGroup = "tuwunel";
 
   format = pkgs.formats.toml { };
-  configFile = format.generate "tuwunel.toml" cfg.settings;
+  renames = {
+    address = [
+      "http"
+      "listen"
+      "address"
+    ];
+    port = [
+      "http"
+      "listen"
+      "port"
+    ];
+    unix_socket_path = [
+      "http"
+      "listen"
+      "unix_socket_path"
+    ];
+    unix_socket_perms = [
+      "http"
+      "listen"
+      "unix_socket_perms"
+    ];
+    max_request_size = [
+      "http"
+      "max_request_size"
+    ];
+    allow_encryption = [
+      "encryption"
+      "allow"
+    ];
+    allow_federation = [
+      "federation"
+      "enable"
+    ];
+    allow_registration = [
+      "registration"
+      "enable"
+    ];
+    trusted_servers = [
+      "federation"
+      "keys"
+      "trusted_servers"
+    ];
+  };
+  pathsToRemove =
+    let
+      inherit (lib) attrsToList optionals hasAttr;
+      inherit (cfg.settings) global;
+    in
+    builtins.concatMap (item: optionals (hasAttr item.name global) [ ([ "global" ] ++ item.value) ]) (
+      attrsToList renames
+    );
+  removeAttrsNested =
+    paths: attrs:
+    lib.filterAttrsRecursive (_: v: v != null) (
+      lib.mapAttrsRecursive (path: value: if builtins.elem path paths then null else value) attrs
+    );
+  configFile = format.generate "tuwunel.toml" (removeAttrsNested pathsToRemove cfg.settings);
 in
 {
   meta.maintainers = with lib.maintainers; [
@@ -84,7 +140,7 @@ in
             example = "example.com";
             description = "The server_name is the name of this server. It is used as a suffix for user and room ids.";
           };
-          global.address = lib.mkOption {
+          global.http.listen.address = lib.mkOption {
             type = lib.types.nullOr (lib.types.listOf lib.types.nonEmptyStr);
             default = null;
             example = [
@@ -96,9 +152,9 @@ in
               If set to `null`, tuwunel will listen on IPv4 and IPv6 localhost.
             '';
           };
-          global.port = lib.mkOption {
-            type = lib.types.listOf lib.types.port;
-            default = [ 6167 ];
+          global.http.listen.port = lib.mkOption {
+            type = lib.types.port;
+            default = 6167;
             description = ''
               The port(s) tuwunel will be running on.
               You need to set up a reverse proxy in your web server (e.g. apache or nginx),
@@ -106,7 +162,7 @@ in
               instance running on this port.
             '';
           };
-          global.unix_socket_path = lib.mkOption {
+          global.http.listen.unix_socket_path = lib.mkOption {
             type = lib.types.nullOr lib.types.path;
             default = null;
             description = ''
@@ -116,17 +172,17 @@ in
               be set to a group your reverse proxy is part of.
             '';
           };
-          global.unix_socket_perms = lib.mkOption {
+          global.http.listen.unix_socket_perms = lib.mkOption {
             type = lib.types.ints.positive;
             default = 660;
             description = "The default permissions (in octal) to create the UNIX socket with.";
           };
-          global.max_request_size = lib.mkOption {
+          global.http.max_request_size = lib.mkOption {
             type = lib.types.ints.positive;
             default = 20000000;
             description = "Max request size in bytes. Don't forget to also change it in the proxy.";
           };
-          global.allow_registration = lib.mkOption {
+          global.registration.enable = lib.mkOption {
             type = lib.types.bool;
             default = false;
             description = ''
@@ -139,19 +195,19 @@ in
               is set to true, users can freely register.
             '';
           };
-          global.allow_encryption = lib.mkOption {
+          global.encryption.allow = lib.mkOption {
             type = lib.types.bool;
             default = true;
             description = "Whether new encrypted rooms can be created. Note: existing rooms will continue to work.";
           };
-          global.allow_federation = lib.mkOption {
+          global.federation.enable = lib.mkOption {
             type = lib.types.bool;
             default = true;
             description = ''
               Whether this server federates with other servers.
             '';
           };
-          global.trusted_servers = lib.mkOption {
+          global.federation.keys.trusted_servers = lib.mkOption {
             type = lib.types.listOf lib.types.nonEmptyStr;
             default = [ "matrix.org" ];
             description = ''
@@ -193,6 +249,13 @@ in
       }
     ];
 
+    warnings = builtins.concatMap (
+      item:
+      lib.optionals (builtins.hasAttr item.name cfg.settings.global) [
+        "Option `services.tuwunel.settings.global.${item.name}` has been moved upstream to `<...>.settings.global.${builtins.concatStringsSep "." item.value}`"
+      ]
+    ) (lib.attrsToList renames);
+
     users.users = lib.mkIf (cfg.user == defaultUser) {
       ${defaultUser} = {
         group = cfg.group;
diff --git a/nixos/tests/matrix/tuwunel.nix b/nixos/tests/matrix/tuwunel.nix
index b3d4e0105cf5..0fb495b47d30 100644
--- a/nixos/tests/matrix/tuwunel.nix
+++ b/nixos/tests/matrix/tuwunel.nix
@@ -12,9 +12,9 @@ in
         enable = true;
         settings.global = {
           server_name = name;
-          address = [ "0.0.0.0" ];
-          allow_registration = true;
-          yes_i_am_very_very_sure_i_want_an_open_registration_server_prone_to_abuse = true;
+          http.listen.address = [ "0.0.0.0" ];
+          registration.enable = true;
+          registration.yes_i_am_very_very_sure_i_want_an_open_registration_server_prone_to_abuse = true;
         };
         extraEnvironment.RUST_BACKTRACE = "yes";
       };
@@ -35,6 +35,7 @@ in
         group = "conduit";
         stateDirectory = "matrix-conduit";
         settings.global = {
+          # test if legacy 1.* options are still read correctly by tuwunel 2.* and no options are doubled
           server_name = name;
           address = [ "0.0.0.0" ];
           allow_registration = true;
