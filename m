From: "Kacper Uminski" <kacper@lysator.liu.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/security.ipa: add option backupServers
Date: Tue, 29 Sep 2026 22:32:37 +0000
Message-ID: <568408.patch.b085e82beb4f@nixpkgs.nixlore.dev>
In-Reply-To: <568408@nixpkgs.nixlore.dev>
References: <568408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568408/commits/b085e82beb4f6af2143c38d92a04ccb7201e0705
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SSSD allows one to specify a backup server in case the main one is
unavailable. This allows one to set security.ipa.backupServers to
configure SSSD accordingly.
---
 nixos/modules/security/ipa.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
index 0951cc0d262d..71406d28cb12 100644
--- a/nixos/modules/security/ipa.nix
+++ b/nixos/modules/security/ipa.nix
@@ -66,6 +66,16 @@ in
         description = "IPA Server hostname.";
       };
 
+      backupServers = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        example = [ "ipa-backup.example.com" ];
+        description = ''
+          A list of backup servers for SSSD to resolve against in case
+          `security.ipa.server` is unavailable.
+        '';
+      };
+
       basedn = lib.mkOption {
         type = lib.types.str;
         example = "dc=example,dc=com";
@@ -201,6 +211,7 @@ in
           admin_server = ${cfg.server}:749
           default_domain = ${cfg.domain}
           pkinit_anchors = FILE:/etc/ipa/ca.crt
+          ${lib.concatLines (map (host: "kdc = ${host}:88") cfg.backupServers)}
         }
 
         [domain_realm]
@@ -269,6 +280,9 @@ in
 
           ipa_domain = cfg.domain;
           ipa_server = "_srv_, ${cfg.server}";
+          ipa_backup_server = lib.mkIf (cfg.backupServers != [ ]) (
+            lib.concatStringsSep ", " cfg.backupServers
+          );
           ipa_hostname = cfg.ipaHostname;
 
           cache_credentials = cfg.cacheCredentials;
