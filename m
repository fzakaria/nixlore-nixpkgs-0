From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/services.nginx.sso: use 'LoadCredential'
Date: Mon, 10 Nov 2025 10:28:50 +0000
Message-ID: <460305.patch.abb3c9aefa56@nixpkgs.nixlore.dev>
In-Reply-To: <460305@nixpkgs.nixlore.dev>
References: <460305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460305/commits/abb3c9aefa56ab22ea7268720db5a8f0000b1f67
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the need for secret files to be readable by `nginx-sso`.

In fact, that was the entire reason for making the service use a named
user account.
---
 nixos/modules/services/security/nginx-sso.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/nginx-sso.nix b/nixos/modules/services/security/nginx-sso.nix
index 130cc4d8e09b..00e3df1f12ae 100644
--- a/nixos/modules/services/security/nginx-sso.nix
+++ b/nixos/modules/services/security/nginx-sso.nix
@@ -9,6 +9,9 @@ let
   cfg = config.services.nginx.sso;
   format = pkgs.formats.yaml { };
   configPath = "/var/lib/nginx-sso/config.yaml";
+  secretsReplacement = utils.genJqSecretsReplacement {
+    loadCredential = true;
+  } cfg.configuration configPath;
 in
 {
   options.services.nginx.sso = {
@@ -47,7 +50,7 @@ in
         Options containing secret data should be set to an attribute set
         with the singleton attribute `_secret` - a string value set to the path
         to the file containing the secret value which should be used in the
-        configuration. This file must be readable by `nginx-sso`.
+        configuration.
       '';
     };
   };
@@ -63,13 +66,14 @@ in
         ExecStartPre = pkgs.writeShellScript "merge-nginx-sso-config" ''
           rm -f '${configPath}'
           # Relies on YAML being a superset of JSON
-          ${utils.genJqSecretsReplacementSnippet cfg.configuration configPath}
+          ${secretsReplacement.script}
         '';
         ExecStart = ''
           ${lib.getExe cfg.package} \
             --config ${configPath} \
             --frontend-dir ${lib.getBin cfg.package}/share/frontend
         '';
+        LoadCredential = secretsReplacement.credentials;
         Restart = "always";
         User = "nginx-sso";
         Group = "nginx-sso";
