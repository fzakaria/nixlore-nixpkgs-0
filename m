From: "Arif Er" <arifer612@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/etesync-dav: refactor hardcoded data directory to a user option
Date: Sat, 11 Oct 2025 08:12:52 +0000
Message-ID: <450932.patch.ae6371d0bed0@nixpkgs.nixlore.dev>
In-Reply-To: <450932@nixpkgs.nixlore.dev>
References: <450932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450932/commits/ae6371d0bed071c571ba13e1534437e2e8aa4e0c
X-GitHub-Login: arifer612
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit refactors the hardcoded ETESYNC_DATA_DIR value to a declarative user
option, defaulting to /var/lib/etesync-dav. This exists because the user should
be allowed to declaratively configure the (name of the) directory where the data
files for EteSync-DAV should go.
---
 nixos/modules/services/misc/etesync-dav.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/etesync-dav.nix b/nixos/modules/services/misc/etesync-dav.nix
index a65af995036e..86fb6ecf8370 100644
--- a/nixos/modules/services/misc/etesync-dav.nix
+++ b/nixos/modules/services/misc/etesync-dav.nix
@@ -13,6 +13,19 @@ in
 
     package = lib.mkPackageOption pkgs "etesync-dav" { };
 
+    dataDir = lib.mkOption {
+      type = lib.types.str // {
+        check =
+          dir:
+          if (lib.hasPrefix "/var/lib/" dir) then
+            true
+          else
+            throw "The option config.services.etesync-dav.dataDir has to be a directory in \"/var/lib/\", not ${dir}.";
+      };
+      default = "/var/lib/etesync-dav";
+      description = "Directory to store the EteSync-DAV data.";
+    };
+
     host = lib.mkOption {
       type = lib.types.str;
       default = "localhost";
@@ -71,21 +84,21 @@ in
         ETESYNC_LISTEN_ADDRESS = cfg.host;
         ETESYNC_LISTEN_PORT = toString cfg.port;
         ETESYNC_URL = cfg.apiUrl;
-        ETESYNC_DATA_DIR = "/var/lib/etesync-dav";
+        ETESYNC_DATA_DIR = cfg.dataDir;
       };
 
       serviceConfig = {
         Type = "simple";
         DynamicUser = true;
-        StateDirectory = "etesync-dav";
+        StateDirectory = (lib.strings.removePrefix "/var/lib/" cfg.dataDir);
         ExecStart = "${cfg.package}/bin/etesync-dav";
         ExecStartPre = lib.mkIf (cfg.sslCertificate != null || cfg.sslCertificateKey != null) (
           pkgs.writers.writeBash "etesync-dav-copy-keys" ''
             ${lib.optionalString (cfg.sslCertificate != null) ''
-              cp ${toString cfg.sslCertificate} $STATE_DIRECTORY/etesync.crt
+              cp ${toString cfg.sslCertificate} ${cfg.dataDir}/etesync.crt
             ''}
             ${lib.optionalString (cfg.sslCertificateKey != null) ''
-              cp ${toString cfg.sslCertificateKey} $STATE_DIRECTORY/etesync.key
+              cp ${toString cfg.sslCertificateKey} ${cfg.dataDir}/etesync.key
             ''}
           ''
         );
