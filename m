From: "Arif Er" <arifer612@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/etesync-dav: refactor hardcoded package to a user option
Date: Sat, 11 Oct 2025 08:12:51 +0000
Message-ID: <450932.patch.eb364b71ae28@nixpkgs.nixlore.dev>
In-Reply-To: <450932@nixpkgs.nixlore.dev>
References: <450932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450932/commits/eb364b71ae28b7ae2427265064e3b18d86a688b1
X-GitHub-Login: arifer612
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit refactors the hardcoded etesync-dav package to a user option that
defaults to pkgs.etesync-dav. This exists because the user should be allowed to
declaratively configure the version of etesync-dav to run.
---
 nixos/modules/services/misc/etesync-dav.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/etesync-dav.nix b/nixos/modules/services/misc/etesync-dav.nix
index 489bd5557a87..a65af995036e 100644
--- a/nixos/modules/services/misc/etesync-dav.nix
+++ b/nixos/modules/services/misc/etesync-dav.nix
@@ -11,6 +11,8 @@ in
   options.services.etesync-dav = {
     enable = lib.mkEnableOption "etesync-dav, end-to-end encrypted sync for contacts, calendars and tasks";
 
+    package = lib.mkPackageOption pkgs "etesync-dav" { };
+
     host = lib.mkOption {
       type = lib.types.str;
       default = "localhost";
@@ -64,7 +66,7 @@ in
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
-      path = [ pkgs.etesync-dav ];
+      path = [ cfg.package ];
       environment = {
         ETESYNC_LISTEN_ADDRESS = cfg.host;
         ETESYNC_LISTEN_PORT = toString cfg.port;
@@ -76,7 +78,7 @@ in
         Type = "simple";
         DynamicUser = true;
         StateDirectory = "etesync-dav";
-        ExecStart = "${pkgs.etesync-dav}/bin/etesync-dav";
+        ExecStart = "${cfg.package}/bin/etesync-dav";
         ExecStartPre = lib.mkIf (cfg.sslCertificate != null || cfg.sslCertificateKey != null) (
           pkgs.writers.writeBash "etesync-dav-copy-keys" ''
             ${lib.optionalString (cfg.sslCertificate != null) ''
