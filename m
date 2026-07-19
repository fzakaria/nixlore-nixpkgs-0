From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mihomo: use lib.types.externalPath for services.mihomo.configFile
Date: Sun, 19 Jul 2026 08:44:06 +0000
Message-ID: <543453.patch.2fea7199b9e8@nixpkgs.nixlore.dev>
In-Reply-To: <543453@nixpkgs.nixlore.dev>
References: <543453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543453/commits/2fea7199b9e884e5ee3f00c003c5425061579241
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/mihomo.nix |  2 +-
 nixos/tests/mihomo.nix                       | 17 ++++++++---------
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/mihomo.nix b/nixos/modules/services/networking/mihomo.nix
index ccafcacb0efc..773256389f34 100644
--- a/nixos/modules/services/networking/mihomo.nix
+++ b/nixos/modules/services/networking/mihomo.nix
@@ -26,7 +26,7 @@ in
     package = lib.mkPackageOption pkgs "mihomo" { };
 
     configFile = lib.mkOption {
-      type = lib.types.path;
+      type = lib.types.externalPath;
       description = "Configuration file to use.";
     };
 
diff --git a/nixos/tests/mihomo.nix b/nixos/tests/mihomo.nix
index aa6bde4810fd..609361c4276f 100644
--- a/nixos/tests/mihomo.nix
+++ b/nixos/tests/mihomo.nix
@@ -13,16 +13,15 @@
 
     services.mihomo = {
       enable = true;
-      configFile = pkgs.writeTextFile {
-        name = "config.yaml";
-        text = ''
-          mixed-port: 7890
-          external-controller: 127.0.0.1:9090
-          authentication:
-          - "user:supersecret"
-        '';
-      };
+      configFile = "/etc/mihomo/config.yaml";
     };
+
+    environment.etc."mihomo/config.yaml".text = ''
+      mixed-port: 7890
+      external-controller: 127.0.0.1:9090
+      authentication:
+      - "user:supersecret"
+    '';
   };
 
   testScript = ''
