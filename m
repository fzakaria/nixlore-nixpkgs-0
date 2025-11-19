From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dpcmd: init
Date: Wed, 19 Nov 2025 08:22:19 +0000
Message-ID: <463123.patch.cc42365a731f@nixpkgs.nixlore.dev>
In-Reply-To: <463123@nixpkgs.nixlore.dev>
References: <463123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463123/commits/cc42365a731fdff9da2fb2a9856e09d9cfd9b626
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/module-list.nix    |  1 +
 nixos/modules/programs/dpcmd.nix | 26 ++++++++++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 nixos/modules/programs/dpcmd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7c0a969f9257..5e183a60554b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -200,6 +200,7 @@
   ./programs/digitalbitbox/default.nix
   ./programs/direnv.nix
   ./programs/dmrconfig.nix
+  ./programs/dpcmd.nix
   ./programs/droidcam.nix
   ./programs/dublin-traceroute.nix
   ./programs/ecryptfs.nix
diff --git a/nixos/modules/programs/dpcmd.nix b/nixos/modules/programs/dpcmd.nix
new file mode 100644
index 000000000000..e5dcaefdc9b9
--- /dev/null
+++ b/nixos/modules/programs/dpcmd.nix
@@ -0,0 +1,26 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.dpcmd;
+in
+{
+  options.programs.dpcmd = {
+    enable = lib.mkEnableOption ''
+      configure dpcmd udev rules and
+      install dpcmd as system package
+    '';
+    package = lib.mkPackageOption pkgs "dediprog-sf100" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.udev.packages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ felixsinger ];
+}
