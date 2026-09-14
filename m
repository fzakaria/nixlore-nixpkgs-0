From: "Celio Grand" <celiogrand@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/todesk: create the daemon log directory, document the dependency
Date: Mon, 14 Sep 2026 06:40:07 +0000
Message-ID: <563106.patch.0ba9ad01f1ad@nixpkgs.nixlore.dev>
In-Reply-To: <563106@nixpkgs.nixlore.dev>
References: <563106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563106/commits/0ba9ad01f1ad261d7827b332a1e179f6eb8d47d0
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two changes to the module:

1. The ToDesk daemon writes its own logs to /var/log/todesk. Because this
   module sets ProtectSystem = "strict", that path is read-only, so the daemon
   logs 18 "boost exception (ignored)" errors on every start and no log file is
   written. This surfaces now because 4.9.6.0 is the first version to ship the
   libzulerLog.so logging library. LogsDirectory = "todesk" creates the
   directory and makes it writable.

2. Document in the option description that enabling this service is what
   provides /var/lib/todesk. The client's wrapper bind-mounts that path and
   bwrap treats a missing --bind source as a fatal error, so the graphical
   client cannot start without it.

Refs: #563106
---
 nixos/modules/services/monitoring/todesk.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/todesk.nix b/nixos/modules/services/monitoring/todesk.nix
index 807d924abfcf..343d634aa077 100644
--- a/nixos/modules/services/monitoring/todesk.nix
+++ b/nixos/modules/services/monitoring/todesk.nix
@@ -10,7 +10,20 @@ let
 in
 {
   options = {
-    services.todesk.enable = lib.mkEnableOption "ToDesk daemon";
+    services.todesk.enable = lib.mkEnableOption "ToDesk daemon" // {
+      description = ''
+        Whether to enable the ToDesk daemon.
+
+        This is also needed by the graphical client in `pkgs.todesk`: its
+        wrapper bind-mounts `/var/lib/todesk` into the FHS environment, and
+        this module is what creates that directory, through the service's
+        systemd `StateDirectory`. Without it the client does not start:
+
+        ```
+        bwrap: Can't find source path /var/lib/todesk: No such file or directory
+        ```
+      '';
+    };
     services.todesk.package = lib.mkPackageOption pkgs "todesk" { };
   };
 
@@ -36,6 +49,7 @@ in
         PrivateTmp = true;
         StateDirectory = "todesk";
         StateDirectoryMode = "0777"; # Desktop application read and write /opt/todesk/config/config.ini. Such a pain!
+        LogsDirectory = "todesk"; # The daemon writes its own logs to /var/log/todesk, which ProtectSystem would otherwise deny.
         ProtectSystem = "strict";
         ProtectHome = "read-only";
         RemoveIPC = "yes";
