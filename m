From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-authentication-service: make injecting secret files easier
Date: Fri, 03 Jul 2026 15:52:15 +0000
Message-ID: <538148.patch.a9eca7061114@nixpkgs.nixlore.dev>
In-Reply-To: <538148@nixpkgs.nixlore.dev>
References: <538148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538148/commits/a9eca70611142b62d042f38ed9901797b4173eda
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think that #537261 is a bad idea since it effectively means that
you'll need to put the entire OIDC configuration into a secret-file[1].

It is NOT WRONG to use the module-system to inject values into e.g.
services, that's literally what it's for! In other words,

    systemd.services.matrix-authentication-service.serviceConfig.LoadCredential = [
      ...
    ];

is the way to go.

This also adds envsubst such that you can reference the credentials
directory via $CREDENTIALS_DIRECTORY.

[1] unless you use sops templates, but that's not a standard NixOS
    solution
---
 .../matrix/matrix-authentication-service.nix  | 27 ++++++++++++++-----
 .../matrix/matrix-authentication-service.nix  |  7 +++--
 2 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
index 8ff62f0dbf28..912a254f3f89 100644
--- a/nixos/modules/services/matrix/matrix-authentication-service.nix
+++ b/nixos/modules/services/matrix/matrix-authentication-service.nix
@@ -67,7 +67,19 @@ in
         [configuration reference](https://element-hq.github.io/matrix-authentication-service/usage/configuration.html)
         for possible values.
 
-        Secrets should be passed in by using the `extraConfigFiles` option.
+        Secrets can be injected as follows:
+
+        ```
+        systemd.services.matrix-authentication-service.serviceConfig.LoadCredential = [
+          "oidc_client_secret:/path/to/my/secret"
+        ];
+        services.matrix-authentication-service.settings.upstream_oauth2.providers = [{
+          client_secret_file = "\''${CREDENTIALS_DIRECTORY}/oidc_client_secret";
+        }];
+        ```
+        `
+        If there's no file-based option for a secret inside matrix-authentication-service,
+        use [](#opt-services.matrix-authentication-service.extraConfigFiles) instead.
       '';
       type = types.submodule {
         freeformType = format.type;
@@ -387,16 +399,18 @@ in
     systemd.services.matrix-authentication-service = rec {
       after = optional cfg.createDatabase "postgresql.service" ++ cfg.serviceDependencies;
       wants = after;
+      path = [ pkgs.envsubst ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         DynamicUser = true;
-        ExecStartPre = ''
-          ${getExe cfg.package} config check \
-            ${concatMapStringsSep " " (x: "--config ${x}") ([ configFile ] ++ cfg.extraConfigFiles)}
+        ExecStartPre = pkgs.writeShellScript "mas-prepare" ''
+          envsubst -i ${configFile} > /run/matrix-authentication-service/config.yaml
+          ${getExe cfg.package} config check --config /run/matrix-authentication-service/config.yaml \
+            ${concatMapStringsSep " " (x: "--config ${x}") cfg.extraConfigFiles}
         '';
         ExecStart = ''
-          ${getExe cfg.package} server \
-            ${concatMapStringsSep " " (x: "--config ${x}") ([ configFile ] ++ cfg.extraConfigFiles)}
+          ${getExe cfg.package} server --config /run/matrix-authentication-service/config.yaml \
+            ${concatMapStringsSep " " (x: "--config ${x}") cfg.extraConfigFiles}
         '';
         Restart = "on-failure";
         RestartSec = "1s";
@@ -438,6 +452,7 @@ in
         # Working and state directories
         StateDirectory = "matrix-authentication-service";
         StateDirectoryMode = "0700";
+        RuntimeDirectory = "matrix-authentication-service";
         WorkingDirectory = "/var/lib/matrix-authentication-service";
       };
     };
diff --git a/nixos/tests/matrix/matrix-authentication-service.nix b/nixos/tests/matrix/matrix-authentication-service.nix
index 2e93652b495e..f93c5d90b093 100644
--- a/nixos/tests/matrix/matrix-authentication-service.nix
+++ b/nixos/tests/matrix/matrix-authentication-service.nix
@@ -67,7 +67,7 @@ in
 
   name = "matrix-authentication-service-upstream";
   meta = {
-    teams = [ lib.teams.matrix ];
+    maintainers = lib.teams.matrix.members;
   };
 
   nodes = {
@@ -237,7 +237,7 @@ in
               {
                 id = masULID;
                 client_id = oidcClientID;
-                client_secret = oidcClientSecret;
+                client_secret_file = "\${CREDENTIALS_DIRECTORY}/oidc_client_secret";
                 issuer = "https://${dexDomain}:5556";
                 scope = "openid email profile";
                 token_endpoint_auth_method = "client_secret_post";
@@ -245,6 +245,9 @@ in
             ];
           };
         };
+        systemd.services.matrix-authentication-service.serviceConfig.SetCredential = [
+          "oidc_client_secret:${oidcClientSecret}"
+        ];
         services.postgresql.authentication = pkgs.lib.mkOverride 10 ''
           local all all trust
           host  all all 127.0.0.1/32 trust
