From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] nixos/moonshine: use SupplementaryGroups for input and uinput groups
Date: Thu, 10 Dec 2026 17:36:36 +0000
Message-ID: <600436.patch.6a4d779c8dd0@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/6a4d779c8dd01ea6586060aec084973571f16f28
X-GitHub-Login: bfortz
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
index 0cd613631455..5426e0d33fae 100644
--- a/nixos/modules/services/networking/moonshine.nix
+++ b/nixos/modules/services/networking/moonshine.nix
@@ -167,22 +167,22 @@ in
         wantedBy = [ "multi-user.target" ];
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
