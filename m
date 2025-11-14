From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/onlyoffice: allow specifying a nonce
Date: Fri, 14 Nov 2025 16:32:52 +0000
Message-ID: <461629.patch.923953d6e275@nixpkgs.nixlore.dev>
In-Reply-To: <461629@nixpkgs.nixlore.dev>
References: <461629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461629/commits/923953d6e275aad548fe2e4e1d3bd3cf171dbdcf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Marcel <me@m4rc3l.de>
(cherry picked from commit acad2ac1d37a4ea3985c7f20f895a1e0701e5228)
---
 .../modules/services/web-apps/onlyoffice.nix  | 30 ++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
index 48e51b13bb39..60621e97929e 100644
--- a/nixos/modules/services/web-apps/onlyoffice.nix
+++ b/nixos/modules/services/web-apps/onlyoffice.nix
@@ -7,6 +7,10 @@
 
 let
   cfg = config.services.onlyoffice;
+  defaultNginxNonceFileContent = "set $secure_link_secret \"mynonce\";";
+  defaultNginxNonceFile = pkgs.writeText "onlyoffice-nonce-nginx.conf" ''
+    ${defaultNginxNonceFileContent}
+  '';
 in
 {
   options.services.onlyoffice = {
@@ -20,6 +24,22 @@ in
       description = "FQDN for the OnlyOffice instance.";
     };
 
+    securityNonceFile = lib.mkOption {
+      type = lib.types.str;
+      default = "${defaultNginxNonceFile}";
+      defaultText = lib.literalExpression ''
+        (pkgs.writeText "onlyoffice-nonce-nginx.conf" \'\'
+          ${defaultNginxNonceFileContent}
+        \'\').outPath;
+      '';
+      description = ''
+        Path to a file that contains a secret to sign web requests.
+        This file should set a 'secure_link_secret' nginx variable,
+        and ideally be managed by a
+        [secret managing scheme](https://wiki.nixos.org/wiki/Comparison_of_secret_managing_schemes).
+      '';
+    };
+
     jwtSecretFile = lib.mkOption {
       type = lib.types.nullOr lib.types.str;
       default = null;
@@ -83,6 +103,12 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    warnings = [
+      (lib.optionalString (cfg.securityNonceFile == "${defaultNginxNonceFile}") ''
+        Please set `options.services.onlyoffice.securityNonceFile`
+        to avoid an (albeit unlikely) information disclosure issue.
+      '')
+    ];
     services = {
       nginx = {
         enable = lib.mkDefault true;
@@ -147,7 +173,7 @@ in
               alias /var/lib/onlyoffice/documentserver/App_Data$1;
               add_header Content-Disposition "attachment; filename*=UTF-8''$arg_filename";
 
-              set $secure_link_secret verysecretstring;
+              include ${cfg.securityNonceFile};
               secure_link $arg_md5,$arg_expires;
               secure_link_md5 "$secure_link_expires$uri$secure_link_secret";
 
@@ -279,7 +305,9 @@ in
 
             # for a mapping of environment variables from the docker container to json options see
             # https://github.com/ONLYOFFICE/Docker-DocumentServer/blob/master/run-document-server.sh
+            FS_SECRET_STRING=$(cut -d '"' -f 2 < ${cfg.securityNonceFile})
             jq '
+              .storage.fs.secretString = "'$FS_SECRET_STRING'" |
               .services.CoAuthoring.server.port = ${toString cfg.port} |
               .services.CoAuthoring.sql.dbHost = "${cfg.postgresHost}" |
               .services.CoAuthoring.sql.dbName = "${cfg.postgresName}" |
