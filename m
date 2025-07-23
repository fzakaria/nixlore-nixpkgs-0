From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lact: allow configuring declaratively
Date: Wed, 23 Jul 2025 21:41:14 +0000
Message-ID: <427876.patch.e2a516cf97ad@nixpkgs.nixlore.dev>
In-Reply-To: <427876@nixpkgs.nixlore.dev>
References: <427876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427876/commits/e2a516cf97ad85b5252cddacca6595e1e67d3e96
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/lact.nix | 30 +++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
index e16712338ab8..e797892b585f 100644
--- a/nixos/modules/services/hardware/lact.nix
+++ b/nixos/modules/services/hardware/lact.nix
@@ -4,9 +4,10 @@
   pkgs,
   ...
 }:
-
 let
   cfg = config.services.lact;
+  configFormat = pkgs.formats.yaml { };
+  configFile = configFormat.generate "lact-config.yaml" cfg.settings;
 in
 {
   meta.maintainers = [ lib.maintainers.johnrtitor ];
@@ -25,15 +26,42 @@ in
     };
 
     package = lib.mkPackageOption pkgs "lact" { };
+
+    settings = lib.mkOption {
+      default = { };
+      type = lib.types.submodule {
+        freeformType = configFormat.type;
+      };
+
+      description = ''
+        Settings for LACT.
+
+        The easiest method of acquiring the settings is to delete
+        {file}`/etc/lact/config.yaml`, enter your settings and look
+        at the file.
+
+        ::: {.note}
+        When `settings` is populated, the config file will be a symbolic link
+        and thus LACT daemon will not be able to modify it through the GUI.
+        :::
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
 
+    environment.etc."lact/config.yaml" = lib.mkIf (cfg.settings != { }) {
+      source = configFile;
+    };
+
     systemd.services.lactd = {
       description = "LACT GPU Control Daemon";
       wantedBy = [ "multi-user.target" ];
+
+      # Restart when the config file changes.
+      restartTriggers = lib.mkIf (cfg.settings != { }) [ configFile ];
     };
   };
 }
