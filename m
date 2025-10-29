From: "meck" <Johan@meck.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] USWM: Add option to pass args to the compositor
Date: Wed, 29 Oct 2025 15:20:52 +0000
Message-ID: <456748.patch.eb4cb69e641e@nixpkgs.nixlore.dev>
In-Reply-To: <456748@nixpkgs.nixlore.dev>
References: <456748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456748/commits/eb4cb69e641e1528dcd1cba2056c2b56c7d48a2e
X-GitHub-Login: meck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this is not possible with the binPath
https://github.com/Vladimir-csp/uwsm?tab=readme-ov-file#syntax-and-behavior
---
 nixos/modules/programs/wayland/uwsm.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
index cbabccb5d9c9..ee61c2ebad3e 100644
--- a/nixos/modules/programs/wayland/uwsm.nix
+++ b/nixos/modules/programs/wayland/uwsm.nix
@@ -16,7 +16,7 @@ let
         [Desktop Entry]
         Name=${opts.prettyName} (UWSM)
         Comment=${opts.comment}
-        Exec=${lib.getExe cfg.package} start -F ${opts.binPath}
+        Exec=${lib.getExe cfg.package} start -F -- ${opts.binPath} ${lib.strings.escapeShellArgs opts.extraArgs}
         Type=Application
       '';
       destination = "/share/wayland-sessions/${opts.name}-uwsm.desktop";
@@ -84,6 +84,13 @@ in
                 '';
                 example = "/run/current-system/sw/bin/ExampleCompositor";
               };
+              extraArgs = lib.mkOption {
+                type = with lib.types; listOf str;
+                default = [ ];
+                description = ''
+                  Extra command-line arguments pass to to the compsitor.
+                '';
+              };
             };
           }
         )
@@ -117,7 +124,12 @@ in
         name: value:
         mk_uwsm_desktop_entry {
           inherit name;
-          inherit (value) prettyName comment binPath;
+          inherit (value)
+            prettyName
+            comment
+            binPath
+            extraArgs
+            ;
         }
       ) cfg.waylandCompositors;
     };
