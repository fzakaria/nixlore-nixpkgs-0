From: "ranidspace" <dev@ranid.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/programs/nxdumpclient: init
Date: Thu, 23 Apr 2026 20:21:54 +0000
Message-ID: <512900.patch.059f30e89e56@nixpkgs.nixlore.dev>
In-Reply-To: <512900@nixpkgs.nixlore.dev>
References: <512900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512900/commits/059f30e89e56967b0507038a096cf6be66d24896
X-GitHub-Login: ranidspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix           |  1 +
 nixos/modules/programs/nxdumpclient.nix | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 nixos/modules/programs/nxdumpclient.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 774140f86d92..25b1c1c32e33 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -285,6 +285,7 @@
   ./programs/noisetorch.nix
   ./programs/npm.nix
   ./programs/ns-usbloader.nix
+  ./programs/nxdumpclient.nix
   ./programs/oblogout.nix
   ./programs/obs-studio.nix
   ./programs/oddjobd.nix
diff --git a/nixos/modules/programs/nxdumpclient.nix b/nixos/modules/programs/nxdumpclient.nix
new file mode 100644
index 000000000000..941b63f237aa
--- /dev/null
+++ b/nixos/modules/programs/nxdumpclient.nix
@@ -0,0 +1,17 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+{
+  options.programs.nxdumpclient = {
+    enable = lib.mkEnableOption "NX Dump Client";
+  };
+
+  config = lib.mkIf config.programs.nxdumpclient.enable {
+    environment.systemPackages = [ pkgs.nxdumpclient ];
+    services.udev.packages = [ pkgs.nxdumpclient ];
+  };
+}
