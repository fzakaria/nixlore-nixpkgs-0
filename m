From: "Bradley Nelson" <bradley@nel.family>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/frigate: allow custom database paths with hardening enabled
Date: Sat, 03 Oct 2026 19:51:08 +0000
Message-ID: <569945.patch.6e412d81d090@nixpkgs.nixlore.dev>
In-Reply-To: <569945@nixpkgs.nixlore.dev>
References: <569945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569945/commits/6e412d81d090197b2fbcc03a1c366c96b9376b05
X-GitHub-Login: BCNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardening introduced in b453b6ed6cfe sets ProtectSystem=strict, which
makes a database configured outside of /var/lib/frigate read-only. SQLite
also needs write access to the directory containing the database for its
journal/WAL files, so frigate fails with "unable to open database file".

Add the database directory to ReadWritePaths when it lives outside of the
state directory. If the database is placed below /home, /root or
/run/user, ProtectHome is disabled and a warning is emitted, because
ProtectHome would otherwise hide it.

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/services/video/frigate.nix | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 6ee20f7cf582..ade586eaad31 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -148,6 +148,14 @@ let
   withCoralUSB = any (d: d.type == "edgetpu" && hasPrefix "usb" d.device or "") detectors;
   withCoralPCI = any (d: d.type == "edgetpu" && hasPrefix "pci" d.device or "") detectors;
   withCoral = withCoralPCI || withCoralUSB;
+
+  databasePath = toString cfg.settings.database.path;
+  # Locations hidden by ProtectHome
+  databaseInHome = any (prefix: hasPrefix prefix databasePath) [
+    "/home/"
+    "/root/"
+    "/run/user/"
+  ];
 in
 
 {
@@ -279,6 +287,14 @@ in
   };
 
   config = mkIf cfg.enable {
+    warnings = optionals databaseInHome [
+      ''
+        services.frigate.settings.database.path is located below a home directory (${databasePath}).
+        This requires disabling the ProtectHome hardening option for the frigate service.
+        Consider moving the database to a location outside of /home, /root and /run/user.
+      ''
+    ];
+
     services.nginx = {
       enable = true;
       additionalModules = with pkgs.nginxModules; [
@@ -780,6 +796,11 @@ in
         StateDirectory = "frigate";
         StateDirectoryMode = "0750";
 
+        # SQLite needs write access to the database directory for its journal/WAL files
+        ReadWritePaths = optionals (!hasPrefix "/var/lib/frigate/" databasePath) [
+          (dirOf databasePath)
+        ];
+
         # Caches
         PrivateTmp = true;
         TemporaryFileSystem = "/dev/shm:mode=1777,nosuid,nodev";
@@ -802,7 +823,8 @@ in
 
         # Protect various system locations/interfaces
         ProtectControlGroups = true;
-        ProtectHome = true;
+        # Required when the database lives in a home directory
+        ProtectHome = !databaseInHome;
         ProtectHostname = true;
         ProtectKernelLogs = true;
         ProtectKernelModules = true;
