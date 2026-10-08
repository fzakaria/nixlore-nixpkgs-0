From: =?utf-8?b?4punLTQ0MDcyOSBbc29waGllXQ==?= <sophie@999eagle.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iocaine: fix address family restrictions
Date: Thu, 08 Oct 2026 07:41:25 +0000
Message-ID: <571630.patch.90f9eb12c2aa@nixpkgs.nixlore.dev>
In-Reply-To: <571630@nixpkgs.nixlore.dev>
References: <571630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571630/commits/90f9eb12c2aacddff4917d199627103139171efa
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/iocaine.nix | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/iocaine.nix b/nixos/modules/services/networking/iocaine.nix
index 9ac0a8a12659..a0899fe70f79 100644
--- a/nixos/modules/services/networking/iocaine.nix
+++ b/nixos/modules/services/networking/iocaine.nix
@@ -37,10 +37,15 @@ let
   hasUDSbind = any (hasPrefix "/") (
     mapAttrsToList (_server: cfg: cfg.bind) (cfg.settings.server or { })
   );
+  hasTCPbind =
+    (cfg.settings == null)
+    || (any (addr: !(hasPrefix "/" addr)) (
+      mapAttrsToList (_server: cfg: cfg.bind) (cfg.settings.server or { })
+    ));
 
   ifHasSettings = optional (cfg.settings != null);
 
-  hasFirewall = cfg.settings.firewall.enable;
+  hasFirewall = cfg.settings.firewall.enable or false;
 
   description = "iocaine, the deadliest poison known to AI";
 in
@@ -182,13 +187,14 @@ in
             MemoryDenyWriteExecute = false;
             NoNewPrivileges = true;
 
-            RestrictAddressFamilies =
-              (optionals hasUDSbind [
-                "AF_INET"
-                "AF_INET6"
-                "AF_UNIX"
-              ])
-              ++ (optionals hasFirewall [ "AF_NETLINK" ]);
+            RestrictAddressFamilies = [
+              "AF_UNIX"
+            ]
+            ++ (optionals hasTCPbind [
+              "AF_INET"
+              "AF_INET6"
+            ])
+            ++ (optionals hasFirewall [ "AF_NETLINK" ]);
 
             RestrictNamespaces = true;
             RestrictRealtime = true;
