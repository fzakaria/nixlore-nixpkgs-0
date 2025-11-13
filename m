From: "Rasheeq Azad" <rasheeqhere@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shadow: Use capabilities for new[ug]idmap
Date: Thu, 13 Nov 2025 07:44:55 +0000
Message-ID: <461172.patch.40f83e843058@nixpkgs.nixlore.dev>
In-Reply-To: <461172@nixpkgs.nixlore.dev>
References: <461172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461172/commits/40f83e843058133da0e051a456eb4a13b66f1cb8
X-GitHub-Login: howtonotwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mirror shadow-maint/shadow@70971457b761cdd6cd507acfc935295b4f3f237f.
---
 nixos/modules/programs/shadow.nix | 53 +++++++++++++++++++++----------
 1 file changed, 36 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index 12c9a84333bf..53b1a75b9c96 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -254,24 +254,43 @@ in
 
       security.wrappers =
         let
-          mkSetuidRoot = source: {
-            setuid = true;
-            owner = "root";
-            group = "root";
-            inherit source;
-          };
+          mkWrapper =
+            name: settings:
+            {
+              owner = "root";
+              group = "root";
+              source = lib.getExe' cfg.package name;
+            }
+            // settings;
         in
-        {
-          su = mkSetuidRoot "${cfg.package.su}/bin/su";
-          sg = mkSetuidRoot "${cfg.package.out}/bin/sg";
-          newgrp = mkSetuidRoot "${cfg.package.out}/bin/newgrp";
-          newuidmap = mkSetuidRoot "${cfg.package.out}/bin/newuidmap";
-          newgidmap = mkSetuidRoot "${cfg.package.out}/bin/newgidmap";
-        }
-        // lib.optionalAttrs config.users.mutableUsers {
-          chsh = mkSetuidRoot "${cfg.package.out}/bin/chsh";
-          passwd = mkSetuidRoot "${cfg.package.out}/bin/passwd";
-        };
+        lib.mapAttrs mkWrapper (
+          {
+            su = {
+              source = "${cfg.package.su}/bin/su";
+              setuid = true;
+            };
+            sg = {
+              setuid = true;
+            };
+            newgrp = {
+              setuid = true;
+            };
+            newuidmap = {
+              capabilities = "cap_setuid+ep";
+            };
+            newgidmap = {
+              capabilities = "cap_setgid+ep";
+            };
+          }
+          // lib.optionalAttrs config.users.mutableUsers {
+            chsh = {
+              setuid = true;
+            };
+            passwd = {
+              setuid = true;
+            };
+          }
+        );
     })
   ];
 }
