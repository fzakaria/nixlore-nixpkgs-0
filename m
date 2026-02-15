From: "diffy" <hello@different-name.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/uwsm: add desktop entries to displayManager again
Date: Sun, 15 Feb 2026 16:17:37 +0000
Message-ID: <490733.patch.2c2802861452@nixpkgs.nixlore.dev>
In-Reply-To: <490733@nixpkgs.nixlore.dev>
References: <490733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490733/commits/2c28028614522765f5e9f62655623e455bce19a2
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/uwsm.nix | 27 ++++++++++++++-----------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
index 6216ba2345a1..2ed6a643f39a 100644
--- a/nixos/modules/programs/wayland/uwsm.nix
+++ b/nixos/modules/programs/wayland/uwsm.nix
@@ -24,6 +24,19 @@ let
         passthru.providedSessions = [ "${opts.name}-uwsm" ];
       };
     });
+
+  desktopEntries = lib.mapAttrsToList (
+    name: value:
+    mk_uwsm_desktop_entry {
+      inherit name;
+      inherit (value)
+        prettyName
+        comment
+        binPath
+        extraArgs
+        ;
+    }
+  ) cfg.waylandCompositors;
 in
 {
   options.programs.uwsm = {
@@ -126,18 +139,8 @@ in
       }
 
       (lib.mkIf (cfg.waylandCompositors != { }) {
-        environment.systemPackages = lib.mapAttrsToList (
-          name: value:
-          mk_uwsm_desktop_entry {
-            inherit name;
-            inherit (value)
-              prettyName
-              comment
-              binPath
-              extraArgs
-              ;
-          }
-        ) cfg.waylandCompositors;
+        environment.systemPackages = desktopEntries;
+        services.displayManager.sessionPackages = desktopEntries;
       })
     ]
   );
