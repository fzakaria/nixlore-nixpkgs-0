From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/librepods: init
Date: Thu, 18 Sep 2025 21:45:37 +0000
Message-ID: <444137.patch.6c19e12a2171@nixpkgs.nixlore.dev>
In-Reply-To: <444137@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137/commits/6c19e12a217147f2ec6c3230e0ff0f5b8268dcc7
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix        |  1 +
 nixos/modules/programs/librepods.nix | 42 ++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 nixos/modules/programs/librepods.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fb773e97f7ef..1c066b30f915 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -257,6 +257,7 @@
   ./programs/lazygit.nix
   ./programs/less.nix
   ./programs/liboping.nix
+  ./programs/librepods.nix
   ./programs/lix.nix
   ./programs/localsend.nix
   ./programs/mdevctl.nix
diff --git a/nixos/modules/programs/librepods.nix b/nixos/modules/programs/librepods.nix
new file mode 100644
index 000000000000..f2d1a35bccb7
--- /dev/null
+++ b/nixos/modules/programs/librepods.nix
@@ -0,0 +1,42 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.librepods;
+in
+{
+  options = {
+    programs.librepods = {
+      enable = lib.mkOption {
+        default = false;
+        type = lib.types.bool;
+        description = ''
+          Whether to configure system to enable librepods.
+          To grant access to a user, it must be part of librepods group:
+          `users.users.alice.extraGroups = ["librepods"];`
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = with pkgs; [ librepods ];
+    users.groups.librepods = { };
+
+    security.wrappers.librepods = {
+      source = lib.getExe pkgs.librepods;
+      capabilities = "cap_net_admin+ep";
+      owner = "root";
+      group = "librepods";
+      permissions = "u+rx,g+x";
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    thefossguy
+    Cameo007
+  ];
+}
