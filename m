From: =?utf-8?q?Jos=C3=A9_Albornoz?= <jojo@eljojo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: add assertion preventing setting DynamicUser and root at the same time
Date: Wed, 18 Feb 2026 21:39:51 +0000
Message-ID: <491875.patch.a22015670db6@nixpkgs.nixlore.dev>
In-Reply-To: <491875@nixpkgs.nixlore.dev>
References: <491875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491875/commits/a22015670db618dbb45ad9f89907ca073a2fdb8d
X-GitHub-Login: eljojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting both values at the same time causes issues with root shell in ssh.
If this assertion gets triggered, a likely fix is something along these lines:

  systemd.services.my-service.serviceConfig.DynamicUser = lib.mkForce false;
---
 nixos/modules/system/boot/systemd.nix | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 467a5d04516f..4ff5427ec71e 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -559,15 +559,24 @@ in
             assertion = false;
             inherit message;
           })
-          (concatLists [
-            (optional
-              (
-                (builtins.elem "network-interfaces.target" service.after)
-                || (builtins.elem "network-interfaces.target" service.wants)
+          (
+            let
+              dynamicUser = service.serviceConfig.DynamicUser or false;
+              user = service.serviceConfig.User or "";
+            in
+            concatLists [
+              (optional
+                (
+                  (builtins.elem "network-interfaces.target" service.after)
+                  || (builtins.elem "network-interfaces.target" service.wants)
+                )
+                "Service '${name}.service' is using the deprecated target network-interfaces.target, which no longer exists. Using network.target is recommended instead."
               )
-              "Service '${name}.service' is using the deprecated target network-interfaces.target, which no longer exists. Using network.target is recommended instead."
-            )
-          ])
+              (optional (dynamicUser == true && user != "" && builtins.hasAttr user config.users.users)
+                "Service '${name}.service' has 'DynamicUser=true' but 'User' is set to '${user}', which is defined in 'users.users'. DynamicUser is for ephemeral auto-allocated users and must not be combined with pre-existing users — it poisons systemd's userdb and breaks $HOME resolution. Either remove 'DynamicUser=true' or don't set 'User' to an existing system user."
+              )
+            ]
+          )
       ) cfg.services
     );
 
