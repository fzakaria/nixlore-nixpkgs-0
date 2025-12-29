From: "mytagssma" <161827049+mytagssma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] btop: fix to show gpu usage with root
Date: Mon, 29 Dec 2025 01:37:09 +0000
Message-ID: <474935.patch.36c6e8c3fbdc@nixpkgs.nixlore.dev>
In-Reply-To: <474935@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935/commits/36c6e8c3fbdce5ab672fb5ca30d6cd7102a60d40
X-GitHub-Login: mytagssma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dd security.wrapper.capabilities="cap_perfmon+ep" via programs.btop.enable
---
 nixos/modules/programs/btop.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 nixos/modules/programs/btop.nix

diff --git a/nixos/modules/programs/btop.nix b/nixos/modules/programs/btop.nix
new file mode 100644
index 000000000000..b27efb5bafe5
--- /dev/null
+++ b/nixos/modules/programs/btop.nix
@@ -0,0 +1,30 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.btop;
+in
+{
+  options = {
+    programs.btop = {
+      enable = lib.mkEnableOption "a setcap wrapper for btop";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    security.wrappers.btop = {
+      owner = "root";
+      group = "root";
+      source = "${pkgs.btop}/bin/btop";
+      capabilities = "cap_perfmon+ep";
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ mytagssma ];
+  };
+}
