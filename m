From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/installer/tools: add meta data to derivations and set maintainer
Date: Mon, 14 Aug 2023 10:31:28 +0000
Message-ID: <249092.patch.345f12fd92f8@nixpkgs.nixlore.dev>
In-Reply-To: <249092@nixpkgs.nixlore.dev>
References: <249092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249092/commits/345f12fd92f8a3d5151f134e8b91272d38316c7c
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/tools.nix | 44 +++++++++++++++++++------
 1 file changed, 34 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 305cc93be565..3db3a8263368 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -6,16 +6,20 @@
 with lib;
 
 let
-  makeProg = args: pkgs.substituteAll (args // {
-    dir = "bin";
-    isExecutable = true;
-    nativeBuildInputs = [
-      pkgs.installShellFiles
-    ];
-    postInstall = ''
-      installManPage ${args.manPage}
-    '';
-  });
+  makeProg = args: pkgs.substituteAll (lib.recursiveUpdate
+    {
+      dir = "bin";
+      isExecutable = true;
+      nativeBuildInputs = [
+        pkgs.installShellFiles
+      ];
+      postInstall = ''
+        installManPage ${args.manPage}
+      '';
+      meta.license = lib.licenses.mit;
+    }
+    args
+  );
 in
 
 {
@@ -114,6 +118,10 @@ in
             src = ./nixos-build-vms/nixos-build-vms.sh;
             inherit (pkgs) runtimeShell;
             manPage = ./manpages/nixos-build-vms.8;
+            meta = {
+              maintainers = [ lib.maintainers.rvdp ];
+              mainProgram = "nixos-build-vms";
+            };
           });
         };
 
@@ -126,6 +134,10 @@ in
               pkgs.util-linuxMinimal
             ];
             manPage = ./manpages/nixos-enter.8;
+            meta = {
+              maintainers = [ lib.maintainers.rvdp ];
+              mainProgram = "nixos-enter";
+            };
           });
         };
 
@@ -140,6 +152,10 @@ in
             inherit (config.system.nixos-generate-config) configuration desktopConfiguration;
             xserverEnabled = config.services.xserver.enable;
             manPage = ./manpages/nixos-generate-config.8;
+            meta = {
+              maintainers = [ ];
+              mainProgram = "nixos-generate-config";
+            };
           });
         };
 
@@ -155,6 +171,10 @@ in
               pkgs.util-linuxMinimal
             ];
             manPage = ./manpages/nixos-install.8;
+            meta = {
+              maintainers = [ lib.maintainers.rvdp ];
+              mainProgram = "nixos-install";
+            };
           });
         };
 
@@ -181,6 +201,10 @@ in
               configurationRevision = config.system.configurationRevision;
             });
             manPage = ./manpages/nixos-version.8;
+            meta = {
+              maintainers = [ lib.maintainers.rvdp ];
+              mainProgram = "nixos-version";
+            };
           });
         };
       };
