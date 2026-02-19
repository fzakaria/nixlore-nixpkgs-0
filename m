From: "Mr.Banana Egg" <183596302+Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Add gtk-nocsd option.
Date: Thu, 19 Feb 2026 04:24:37 +0000
Message-ID: <491971.patch.9591bffa19d4@nixpkgs.nixlore.dev>
In-Reply-To: <491971@nixpkgs.nixlore.dev>
References: <491971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491971/commits/9591bffa19d45625ab53f296524379dd9d6130c3
X-GitHub-Login: Mr-Banana-Egg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gtk-nocsd.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 nixos/modules/programs/gtk-nocsd.nix

diff --git a/nixos/modules/programs/gtk-nocsd.nix b/nixos/modules/programs/gtk-nocsd.nix
new file mode 100644
index 000000000000..5b8f762267b8
--- /dev/null
+++ b/nixos/modules/programs/gtk-nocsd.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+{
+
+options.programs.gtk-nocsd = {
+    enable = lib.mkEnableOption "gtk-nocsd system-wide.";
+};
+
+config = lib.mkIf config.programs.gtk-nocsd.enable {
+environment.sessionVariables = {
+    GTK_CSD = "0";
+    LD_PRELOAD = "${gtk-nocsd}/lib/libgtk-nocsd.so.0";
+  };
+environment.systemPackages with pkgs = [ gtk-nocsd ];
+};
+meta.maintainers = with lib.maintainers; [ mr-banana-egg ];
+}
