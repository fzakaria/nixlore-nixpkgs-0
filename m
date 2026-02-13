From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/kapsule: init
Date: Fri, 13 Feb 2026 16:00:20 +0000
Message-ID: <490149.patch.de73d40e453b@nixpkgs.nixlore.dev>
In-Reply-To: <490149@nixpkgs.nixlore.dev>
References: <490149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490149/commits/de73d40e453b0fa9ec82da44c596f032a32a8751
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix       |  1 +
 nixos/modules/programs/kapsule.nix  | 49 +++++++++++++++++++++++++++++
 pkgs/kde/plasma/kapsule/default.nix |  1 +
 3 files changed, 51 insertions(+)
 create mode 100644 nixos/modules/programs/kapsule.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9d81f8a6b674..c6aeae3badd1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -247,6 +247,7 @@
   ./programs/joycond-cemuhook.nix
   ./programs/k3b.nix
   ./programs/k40-whisperer.nix
+  ./programs/kapsule.nix
   ./programs/kbdlight.nix
   ./programs/kclock.nix
   ./programs/kde-pim.nix
diff --git a/nixos/modules/programs/kapsule.nix b/nixos/modules/programs/kapsule.nix
new file mode 100644
index 000000000000..54d3c47741c1
--- /dev/null
+++ b/nixos/modules/programs/kapsule.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.kapsule;
+in
+{
+  options.programs.kapsule = {
+    enable = lib.mkEnableOption "kapsule";
+    package = lib.mkPackageOption pkgs [
+      "kdePackages"
+      "kapsule"
+    ] { };
+    settings = lib.mkOption {
+
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    systemd.packages = [ cfg.package ];
+    services.dbus.packages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package ];
+
+    virtualisation.incus = {
+      enable = true;
+      socketActivation = lib.mkDefault true;
+    };
+
+    systemd.services.incus = {
+      # See https://invent.kde.org/kde-linux/kapsule/-/blob/d311acfdef187433568e32fada90a0f6dcfaac9b/data/systemd/system/incus.service.d/kapsule-log-dir.conf
+      serviceConfig = {
+        ExecStart = lib.mkAfter [
+          ""
+          "${config.virtualisation.incus.package}/bin/incusd --group=wheel --logfile=/var/log/incus/incusd.log"
+        ];
+      };
+    };
+
+    systemd.services.kapsule-daemon = {
+      path = [ config.virtualisation.incus.package ];
+    };
+
+    systemd.tmpfiles.rules = [
+      "d /var/log/incus 0750 root root - -"
+    ];
+  };
+}
diff --git a/pkgs/kde/plasma/kapsule/default.nix b/pkgs/kde/plasma/kapsule/default.nix
index f8cc5c4d39d7..fe6caae2fac6 100644
--- a/pkgs/kde/plasma/kapsule/default.nix
+++ b/pkgs/kde/plasma/kapsule/default.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0-unstable-2026-02-10";
 
   patches = [
+    # https://invent.kde.org/kde-linux/kapsule/-/merge_requests/2
     ./path-fix.patch
   ];
 
