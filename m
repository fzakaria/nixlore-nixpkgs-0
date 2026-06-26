From: "eveeifyeve" <kbkk7250@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/services: add service readiness protocol support
Date: Fri, 26 Jun 2026 14:25:32 +0000
Message-ID: <535695.patch.03deb31b6bff@nixpkgs.nixlore.dev>
In-Reply-To: <535695@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695/commits/03deb31b6bffea2f119bdec297672bd94413a907
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/services/service.nix                         | 15 +++++++++++++++
 nixos/modules/system/service/systemd/service.nix |  4 +++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/lib/services/service.nix b/lib/services/service.nix
index 1bcf0845f0d7..57b40e7dbd66 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -50,5 +50,20 @@ in
         '';
       };
     };
+
+    notificationProtocol = mkOption {
+      type = types.listOf (
+        types.enum [
+          "systemd"
+          "s6"
+        ]
+      );
+
+      default = [ ];
+      apply = v: lib.unique v;
+      description = ''
+        Notification protocol that this service supports with the underlying service manager.
+      '';
+    };
   };
 }
diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
index 5fdf70c53b08..cc764fc18dce 100644
--- a/nixos/modules/system/service/systemd/service.nix
+++ b/nixos/modules/system/service/systemd/service.nix
@@ -170,7 +170,9 @@ in
       # TODO description;
       wantedBy = lib.mkDefault [ "multi-user.target" ];
       serviceConfig = {
-        Type = lib.mkDefault "simple";
+        Type = lib.mkDefault (
+          if (config.serviceManager.notificationProtocol == "systemd") then "notify" else "simple"
+        );
         Restart = lib.mkDefault "always";
         RestartSec = lib.mkDefault "5";
         ExecStart = [
