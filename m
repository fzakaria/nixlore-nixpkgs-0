From: =?utf-8?q?L=C6=B0=C6=A1ng_Vi=E1=BB=87t_Ho=C3=A0ng?= <tcm4095@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/getty: add `enable` option
Date: Mon, 01 Jun 2026 09:56:40 +0000
Message-ID: <526690.patch.ca1bd8079de8@nixpkgs.nixlore.dev>
In-Reply-To: <526690@nixpkgs.nixlore.dev>
References: <526690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526690/commits/ca1bd8079de83f871e325d2434d43ce352dfc34e
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/console.nix       | 2 ++
 nixos/modules/services/ttys/getty.nix  | 5 ++++-
 nixos/modules/services/ttys/kmscon.nix | 9 +++------
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 2b8759a46e62..ebbe7300371c 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -162,6 +162,8 @@ in
     (lib.mkIf cfg.enable (
       lib.mkMerge [
         {
+          services.getty.enable = true;
+
           environment.systemPackages = [ pkgs.kbd ];
 
           # Let systemd-vconsole-setup.service do the work of setting up the
diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
index eca2b1e1add2..eba3167a7f66 100644
--- a/nixos/modules/services/ttys/getty.nix
+++ b/nixos/modules/services/ttys/getty.nix
@@ -10,6 +10,7 @@ let
     literalExpression
     maintainers
     mkDefault
+    mkEnableOption
     mkIf
     mkOption
     mkRemovedOptionModule
@@ -67,6 +68,8 @@ in
 
     services.getty = {
 
+      enable = mkEnableOption "getty";
+
       autologinUser = mkOption {
         type = types.nullOr types.str;
         default = null;
@@ -143,7 +146,7 @@ in
 
   ###### implementation
 
-  config = mkIf config.console.enable {
+  config = mkIf cfg.enable {
     # Note: this is set here rather than up there so that changing
     # nixos.label would not rebuild manual pages
     services.getty.greetingLine = mkDefault ''<<< Welcome to ${config.system.nixos.distroName} ${config.system.nixos.label} (\m) - \l >>>'';
diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index 931fac1123c6..d9bc80c481f6 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -148,6 +148,8 @@ in
       }
     ];
 
+    services.getty.enable = true;
+
     services.kmscon.config = lib.mkIf cfg.useXkbConfig (
       lib.mapAttrs (_: lib.mkDefault) (
         lib.filterAttrs (_: v: v != "") {
@@ -189,15 +191,10 @@ in
 
       restartIfChanged = false;
       # logind spawns autovt@ttyN.service on VT switch; point it at kmscon
+      # getty module also uses autovt@tty1 to pull tty1 in
       aliases = [ "autovt@.service" ];
     };
 
-    # tty1 is special: logind does not spawn autovt@tty1, it expects a static
-    # pull-in via getty.target. With getty@ suppressed, we must replace it.
-    systemd.targets.getty.wants = lib.mkIf (!config.services.displayManager.enable) [
-      "kmsconvt@tty1.service"
-    ];
-
     systemd.suppressedSystemUnits = [ "getty@.service" ];
 
     security.pam.services.kmscon = lib.mkIf cfg.config.libseat {
