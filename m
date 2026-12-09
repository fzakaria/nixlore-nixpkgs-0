From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/moonshine: use SupplementaryGroups for input and uinput groups
Date: Wed, 09 Dec 2026 22:01:00 +0000
Message-ID: <600044.patch.3fde3f9bcc13@nixpkgs.nixlore.dev>
In-Reply-To: <600044@nixpkgs.nixlore.dev>
References: <600044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600044/commits/3fde3f9bcc13eeb5a2bc807a1538fb43aa16faf1
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the user in the input and uinput groups without their knowledge is a
security risk.
uinput access allows any software to emulate arbitrary input.
input access allows any software to access all input devices.

This should be restricted to moonshine only.
---
 .../modules/services/networking/moonshine.nix | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
index c90630b9ebd1..9bc9b9af73d2 100644
--- a/nixos/modules/services/networking/moonshine.nix
+++ b/nixos/modules/services/networking/moonshine.nix
@@ -167,22 +167,22 @@ in
         wantedBy = [ "default.target" ];
         path = cfg.extraPackages;
         environment = cfg.environment;
-        serviceConfig.ExecStart = [
-          ""
-          "${lib.getExe' cfg.package "start-moonshine.sh"} ${configFile}"
-        ];
+        serviceConfig = {
+          ExecStart = [
+            ""
+            "${lib.getExe' cfg.package "start-moonshine.sh"} ${configFile}"
+          ];
+          SupplementaryGroups = [
+            "input"
+            "uinput"
+          ];
+        };
       };
     };
 
     users = {
       groups.moonshine = { };
-      users.${cfg.user} = {
-        linger = true;
-        extraGroups = [
-          "input"
-          "uinput"
-        ];
-      };
+      users.${cfg.user}.linger = true;
     };
   };
 }
