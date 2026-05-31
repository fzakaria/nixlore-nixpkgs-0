From: "Uzlkav" <177883133+Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ladybird: add package option
Date: Sun, 31 May 2026 02:07:44 +0000
Message-ID: <526194.patch.bc4112bfe70e@nixpkgs.nixlore.dev>
In-Reply-To: <526194@nixpkgs.nixlore.dev>
References: <526194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526194/commits/bc4112bfe70e526124493fa670b005a4a2d03b2c
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ladybird.nix | 30 +++++++++++++++++++++++------
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/ladybird.nix b/nixos/modules/programs/ladybird.nix
index 20183f55c982..007ac4e4c1e6 100644
--- a/nixos/modules/programs/ladybird.nix
+++ b/nixos/modules/programs/ladybird.nix
@@ -9,12 +9,30 @@ let
   cfg = config.programs.ladybird;
 in
 {
-  options = {
-    programs.ladybird.enable = lib.mkEnableOption "the Ladybird web browser";
+  options.programs.ladybird = {
+    enable = lib.mkEnableOption "the Ladybird web browser";
+    package = lib.mkPackageOption pkgs "ladybird" { };
+    gui = lib.mkOption {
+      type = lib.types.str;
+      default = null;
+      description = ''
+        Which gui framework to use, one of "Qt", "Gtk", "Appkit" (Darwin only)
+      '';
+      example = "Gtk";
+    };
   };
 
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.ladybird ];
-    fonts.fontDir.enable = true;
-  };
+  config =
+    let
+      package = cfg.package.override (
+        lib.optionalAttrs (cfg.gui != null) {
+          withGui = cfg.gui;
+        }
+      );
+    in
+    lib.mkIf cfg.enable {
+      environment.systemPackages = [ cfg.package ];
+      fonts.fontDir.enable = true;
+    };
+
 }
