From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/oo7: refactor module layout
Date: Fri, 10 Jul 2026 22:39:21 +0000
Message-ID: <540535.patch.29e5cc271e88@nixpkgs.nixlore.dev>
In-Reply-To: <540535@nixpkgs.nixlore.dev>
References: <540535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540535/commits/29e5cc271e88d423cdee4f365666ed213cb9e403
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/oo7.nix | 32 ++++++++++++-------------
 1 file changed, 15 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/desktops/oo7.nix b/nixos/modules/services/desktops/oo7.nix
index 739f2cc69ac0..42534656b81f 100644
--- a/nixos/modules/services/desktops/oo7.nix
+++ b/nixos/modules/services/desktops/oo7.nix
@@ -16,28 +16,26 @@ in
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ pkgs.oo7 ];
-
     services.dbus.packages = [ pkgs.oo7-server ];
 
-    systemd.packages = [ pkgs.oo7-server ];
-
-    systemd.user.services.oo7-daemon.wantedBy = [ "default.target" ];
-
-    xdg.portal.extraPortals = [ pkgs.oo7-portal ];
+    systemd = {
+      packages = [ pkgs.oo7-server ];
+      user.services.oo7-daemon.wantedBy = [ "default.target" ];
+    };
 
-    security.pam.services.login.oo7.enable = true;
+    security = {
+      pam.services.login.oo7.enable = true;
 
-    security.wrappers.oo7-daemon = {
-      owner = "root";
-      group = "root";
-      capabilities = "cap_ipc_lock=ep";
-      source = "${pkgs.oo7-server}/libexec/oo7-daemon";
+      wrappers.oo7-daemon = {
+        owner = "root";
+        group = "root";
+        capabilities = "cap_ipc_lock=ep";
+        source = "${pkgs.oo7-server}/libexec/oo7-daemon";
+      };
     };
-  };
 
-  meta = {
-    inherit (pkgs.oo7.meta)
-      maintainers
-      ;
+    xdg.portal.extraPortals = [ pkgs.oo7-portal ];
   };
+
+  meta = { inherit (pkgs.oo7.meta) maintainers; };
 }
