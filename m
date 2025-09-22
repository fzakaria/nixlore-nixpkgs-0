From: "chun" <lamchunyu00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/scx-loader: change scheduler_config to use nix instead of TOML
Date: Mon, 22 Sep 2025 13:46:42 +0000
Message-ID: <445224.patch.251122b79ca9@nixpkgs.nixlore.dev>
In-Reply-To: <445224@nixpkgs.nixlore.dev>
References: <445224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445224/commits/251122b79ca93d5b0611f8d6d18dc7bde008941c
X-GitHub-Login: gunbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/scheduling/scx-loader.nix        | 98 +++++++++++++------
 1 file changed, 67 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
index bf7179421712..b48149ae7bac 100644
--- a/nixos/modules/services/scheduling/scx-loader.nix
+++ b/nixos/modules/services/scheduling/scx-loader.nix
@@ -7,6 +7,7 @@
 }:
 let
   cfg = config.services.scx_loader;
+  tomlFormat = pkgs.formats.toml { };
 in
 {
   options.services.scx_loader = {
@@ -63,44 +64,79 @@ in
     };
 
     scheduler_config = lib.mkOption {
-      type = lib.types.lines;
-      default = "";
-      example = ''
-        [scheds.scx_rustland]
-        auto_mode = []
-        gaming_mode = []
-        lowlatency_mode = []
-        powersave_mode = []
-        server_mode = []
-
-        [scheds.scx_lavd]
-        auto_mode = []
-        gaming_mode = ["--performance"]
-        lowlatency_mode = ["--performance"]
-        powersave_mode = ["--powersave"]
-        server_mode = []
-
-        [scheds.scx_flash]
-        auto_mode = []
-        gaming_mode = ["-m", "all"]
-        lowlatency_mode = ["-m", "performance", "-w", "-C", "0"]
-        powersave_mode = ["-m", "powersave", "-I", "10000", "-t", "10000", "-s", "10000", "-S", "1000"]
-        server_mode = ["-m", "all", "-s", "20000", "-S", "1000", "-I", "-1", "-D", "-L"]
-      '';
+      type = tomlFormat.type;
+      default = { };
+      example = {
+        scheds = {
+          scx_rustland = {
+            auto_mode = [ ];
+            gaming_mode = [ ];
+            lowlatency_mode = [ ];
+            powersave_mode = [ ];
+            server_mode = [ ];
+          };
+          scx_lavd = {
+            auto_mode = [ ];
+            gaming_mode = [ "--performance" ];
+            lowlatency_mode = [ "--performance" ];
+            powersave_mode = [ "--powersave" ];
+            server_mode = [ ];
+          };
+          scx_flash = {
+            auto_mode = [ ];
+            gaming_mode = [
+              "-m"
+              "all"
+            ];
+            lowlatency_mode = [
+              "-m"
+              "performance"
+              "-w"
+              "-C"
+              "0"
+            ];
+            powersave_mode = [
+              "-m"
+              "powersave"
+              "-I"
+              "10000"
+              "-t"
+              "10000"
+              "-s"
+              "10000"
+              "-S"
+              "1000"
+            ];
+            server_mode = [
+              "-m"
+              "all"
+              "-s"
+              "20000"
+              "-S"
+              "1000"
+              "-I"
+              "-1"
+              "-D"
+              "-L"
+            ];
+          };
+        };
+      };
       description = ''
-        Scheduler configuration in TOML format. This will be added to the generated config file
+        Scheduler configuration. This will be added to the generated TOML config file
         after the default_sched and default_mode settings.
       '';
     };
   };
 
   config = lib.mkIf cfg.enable {
-    environment.etc."scx_loader/config.toml".text = ''
-      default_sched = "${cfg.default_sched}"
-      default_mode = "${cfg.default_mode}"
-
-      ${cfg.scheduler_config}
-    '';
+    environment.etc."scx_loader/config.toml".source = tomlFormat.generate "config.toml" (
+      cfg.scheduler_config
+      // {
+        default_sched = cfg.default_sched;
+        default_mode = cfg.default_mode;
+      }
+    );
 
     systemd.services.scx_loader = {
       description = "DBUS on-demand loader of sched_ext schedulers";
