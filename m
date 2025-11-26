From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] treewide: replace "${hostName}.${domain}" & similar with networking.fqdn
Date: Wed, 26 Nov 2025 05:20:09 +0000
Message-ID: <465155.patch.64d4cbee162a@nixpkgs.nixlore.dev>
In-Reply-To: <465155@nixpkgs.nixlore.dev>
References: <465155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465155/commits/64d4cbee162a5e58da6cb5a2bc8037790458841e
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/network.nix                          | 4 ++--
 nixos/modules/config/networking.nix                    | 6 +++---
 nixos/modules/security/ipa.nix                         | 4 ++--
 nixos/modules/services/matrix/synapse.md               | 2 +-
 nixos/modules/services/misc/radicle.nix                | 6 +++---
 nixos/modules/services/networking/jibri/default.nix    | 7 +------
 nixos/modules/services/web-apps/agorakit.nix           | 5 ++---
 nixos/modules/services/web-apps/anuko-time-tracker.nix | 5 ++---
 nixos/modules/services/web-apps/matomo.nix             | 2 +-
 nixos/modules/services/web-apps/monica.nix             | 5 ++---
 nixos/tests/openafs.nix                                | 2 +-
 11 files changed, 20 insertions(+), 28 deletions(-)

diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
index e65767e7fb99..5f8d6d1411b1 100644
--- a/nixos/lib/testing/network.nix
+++ b/nixos/lib/testing/network.nix
@@ -97,8 +97,8 @@ let
             config = nodes.${m'};
             hostnames =
               optionalString (
-                config.networking.domain != null
-              ) "${config.networking.hostName}.${config.networking.domain} "
+                config.networking.fqdnOrHostName != config.networking.hostName
+              ) "${config.networking.fqdn} "
               + "${config.networking.hostName}\n";
           in
           optionalString (
diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index c71147c4f72a..c82cc53fbcba 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -174,9 +174,9 @@ in
     # hostname and FQDN correctly:
     networking.hosts =
       let
-        hostnames = # Note: The FQDN (canonical hostname) has to come first:
-          lib.optional (cfg.hostName != "" && cfg.domain != null) "${cfg.hostName}.${cfg.domain}"
-          ++ lib.optional (cfg.hostName != "") cfg.hostName; # Then the hostname (without the domain)
+        hostnames = # If hostName isn't an FQDN (canonical hostname), that has to come first:
+          lib.optional (cfg.fqdnOrHostName != cfg.hostName) cfg.fqdn
+          ++ lib.optional (cfg.hostName != "") cfg.hostName;
       in
       {
         "127.0.0.2" = hostnames;
diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
index b9ed5ff36bf7..43b62f6edbbc 100644
--- a/nixos/modules/security/ipa.nix
+++ b/nixos/modules/security/ipa.nix
@@ -94,12 +94,12 @@ in
         type = lib.types.str;
         example = "myworkstation.example.com";
         default =
-          if config.networking.domain != null then
+          if (builtins.tryEval config.networking.fqdn).success then
             config.networking.fqdn
           else
             "${config.networking.hostName}.${cfg.domain}";
         defaultText = lib.literalExpression ''
-          if config.networking.domain != null then config.networking.fqdn
+          if (builtins.tryEval config.networking.fqdn).success then config.networking.fqdn
           else "''${networking.hostName}.''${security.ipa.domain}"
         '';
         description = "Fully-qualified hostname used to identify this host in the IPA domain.";
diff --git a/nixos/modules/services/matrix/synapse.md b/nixos/modules/services/matrix/synapse.md
index 7ca8e1c354ff..23b167b26a40 100644
--- a/nixos/modules/services/matrix/synapse.md
+++ b/nixos/modules/services/matrix/synapse.md
@@ -51,7 +51,7 @@ please refer to the
   ...
 }:
 let
-  fqdn = "${config.networking.hostName}.${config.networking.domain}";
+  fqdn = config.networking.fqdn;
   baseUrl = "https://${fqdn}";
   clientConfig."m.homeserver".base_url = baseUrl;
   serverConfig."m.server" = "${fqdn}:443";
diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
index 37b59003fdd4..a3fdfbf1c9e7 100644
--- a/nixos/modules/services/misc/radicle.nix
+++ b/nixos/modules/services/misc/radicle.nix
@@ -243,8 +243,8 @@ in
             lib.types.submodule (
               lib.recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {
                 options.serverName = {
-                  default = "radicle-${config.networking.hostName}.${config.networking.domain}";
-                  defaultText = "radicle-\${config.networking.hostName}.\${config.networking.domain}";
+                  default = "radicle-${config.networking.fqdnOrHostName}";
+                  defaultText = "radicle-\${config.networking.fqdnOrHostName}";
                 };
               }
             )
@@ -263,7 +263,7 @@ in
             With this option, you can customize an nginx virtual host which already has sensible defaults for `radicle-httpd`.
             Set to `{}` if you do not need any customization to the virtual host.
             If enabled, then by default, the {option}`serverName` is
-            `radicle-''${config.networking.hostName}.''${config.networking.domain}`,
+            `radicle-''${config.networking.fqdnOrHostName}`,
             TLS is active, and certificates are acquired via ACME.
             If this is set to null (the default), no nginx virtual host will be configured.
           '';
diff --git a/nixos/modules/services/networking/jibri/default.nix b/nixos/modules/services/networking/jibri/default.nix
index ea99cb0f321e..b3bd3b4742b0 100644
--- a/nixos/modules/services/networking/jibri/default.nix
+++ b/nixos/modules/services/networking/jibri/default.nix
@@ -296,12 +296,7 @@ in
 
             config =
               let
-                nick = mkDefault (
-                  builtins.replaceStrings [ "." ] [ "-" ] (
-                    config.networking.hostName
-                    + optionalString (config.networking.domain != null) ".${config.networking.domain}"
-                  )
-                );
+                nick = mkDefault (builtins.replaceStrings [ "." ] [ "-" ] config.networking.fqdnOrHostName);
               in
               {
                 call.login.username = nick;
diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index 84bda144718f..548b5233be12 100644
--- a/nixos/modules/services/web-apps/agorakit.nix
+++ b/nixos/modules/services/web-apps/agorakit.nix
@@ -61,9 +61,8 @@ in
 
     hostName = lib.mkOption {
       type = lib.types.str;
-      default =
-        if config.networking.domain != null then config.networking.fqdn else config.networking.hostName;
-      defaultText = lib.literalExpression "config.networking.fqdn";
+      default = config.networking.fqdnOrHostName;
+      defaultText = lib.literalExpression "config.networking.fqdnOrHostName";
       example = "agorakit.example.com";
       description = ''
         The hostname to serve agorakit on.
diff --git a/nixos/modules/services/web-apps/anuko-time-tracker.nix b/nixos/modules/services/web-apps/anuko-time-tracker.nix
index 4a07c54865cb..1d64e6b6275e 100644
--- a/nixos/modules/services/web-apps/anuko-time-tracker.nix
+++ b/nixos/modules/services/web-apps/anuko-time-tracker.nix
@@ -124,9 +124,8 @@ in
 
     hostname = lib.mkOption {
       type = lib.types.str;
-      default =
-        if config.networking.domain != null then config.networking.fqdn else config.networking.hostName;
-      defaultText = lib.literalExpression "config.networking.fqdn";
+      default = config.networking.fqdnOrHostName;
+      defaultText = lib.literalExpression "config.networking.fqdnOrHostName";
       example = "anuko.example.com";
       description = ''
         The hostname to serve Anuko Time Tracker on.
diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
index 29f73ab5458d..de104610f40f 100644
--- a/nixos/modules/services/web-apps/matomo.nix
+++ b/nixos/modules/services/web-apps/matomo.nix
@@ -124,7 +124,7 @@ in
           Either this option or the webServerUser option is mandatory.
           Set this to {} to just enable the virtualHost if you don't need any customization.
           If enabled, then by default, the {option}`serverName` is
-          `''${user}.''${config.networking.hostName}.''${config.networking.domain}`,
+          `''${user}.''${config.networking.fqdnOrHostName}`,
           SSL is active, and certificates are acquired via ACME.
           If this is set to null (the default), no nginx virtualHost will be configured.
         '';
diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
index 2b0b1976422f..8c2cc772a349 100644
--- a/nixos/modules/services/web-apps/monica.nix
+++ b/nixos/modules/services/web-apps/monica.nix
@@ -64,9 +64,8 @@ in
 
     hostname = lib.mkOption {
       type = lib.types.str;
-      default =
-        if config.networking.domain != null then config.networking.fqdn else config.networking.hostName;
-      defaultText = lib.literalExpression "config.networking.fqdn";
+      default = config.networking.fqdnOrHostName;
+      defaultText = lib.literalExpression "config.networking.fqdnOrHostName";
       example = "monica.example.com";
       description = ''
         The hostname to serve monica on.
diff --git a/nixos/tests/openafs.nix b/nixos/tests/openafs.nix
index cfd072fbb23b..48ab9bee7811 100644
--- a/nixos/tests/openafs.nix
+++ b/nixos/tests/openafs.nix
@@ -11,7 +11,7 @@ in
       cellServDB = {
         ${cellName} = lib.mapAttrsToList (_: config: {
           ip = config.networking.primaryIPAddress;
-          dnsname = "${config.networking.hostName}.${config.networking.domain}";
+          dnsname = config.networking.fqdn;
         }) nodes;
       };
     in
