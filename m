From: "mytagssma" <161827049+mytagssma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allowing gpu usage in btop
Date: Thu, 25 Dec 2025 06:49:34 +0000
Message-ID: <474020.patch.293492a0b2d7@nixpkgs.nixlore.dev>
In-Reply-To: <474020@nixpkgs.nixlore.dev>
References: <474020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474020/commits/293492a0b2d775496eb2804e3539017e1477b5e7
X-GitHub-Login: mytagssma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/btop.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 nixos/modules/hardware/video/btop.nix

diff --git a/nixos/modules/hardware/video/btop.nix b/nixos/modules/hardware/video/btop.nix
new file mode 100644
index 000000000000..b27efb5bafe5
--- /dev/null
+++ b/nixos/modules/hardware/video/btop.nix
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
