From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/switchable-system: only include the switch-inhibitors check when we have inhibitors
Date: Tue, 06 Jan 2026 21:51:45 +0000
Message-ID: <477561.patch.a998d196ab12@nixpkgs.nixlore.dev>
In-Reply-To: <477561@nixpkgs.nixlore.dev>
References: <477561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477561/commits/a998d196ab124b32a0316efba132a9eb73f90480
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/activation/switchable-system.nix   | 119 +++++++++---------
 1 file changed, 60 insertions(+), 59 deletions(-)

diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
index c7261a8336a6..45b5caac7734 100644
--- a/nixos/modules/system/activation/switchable-system.nix
+++ b/nixos/modules/system/activation/switchable-system.nix
@@ -78,68 +78,69 @@
           sha256sum = lib.getExe' pkgs.coreutils "sha256sum";
           diff = lib.getExe' pkgs.diffutils "diff";
         in
-        # bash
-        ''
-          incoming="''${1-}"
-          action="''${2-}"
-
-          if [ "$action" == "boot" ]; then
-            echo "Not checking switch inhibitors (action = $action)"
-            exit
-          fi
-
-          echo -n "Checking switch inhibitors..."
-
-          booted_inhibitors="$(${realpath} /run/booted-system)/switch-inhibitors"
-          booted_inhibitors_sha="$(
-            if [ -f "$booted_inhibitors" ]; then
-              ${sha256sum} - < "$booted_inhibitors"
-            else
-              echo 'none'
+        lib.mkIf (lib.length config.system.switch.inhibitors > 0)
+          # bash
+          ''
+            incoming="''${1-}"
+            action="''${2-}"
+
+            if [ "$action" == "boot" ]; then
+              echo "Not checking switch inhibitors (action = $action)"
+              exit
+            fi
+
+            echo -n "Checking switch inhibitors..."
+
+            booted_inhibitors="$(${realpath} /run/booted-system)/switch-inhibitors"
+            booted_inhibitors_sha="$(
+              if [ -f "$booted_inhibitors" ]; then
+                ${sha256sum} - < "$booted_inhibitors"
+              else
+                echo 'none'
+              fi
+            )"
+
+            if [ "$booted_inhibitors_sha" == "none" ]; then
+              echo
+              echo "The previous configuration did not specify switch inhibitors, nothing to check."
+              exit
             fi
-          )"
-
-          if [ "$booted_inhibitors_sha" == "none" ]; then
-            echo
-            echo "The previous configuration did not specify switch inhibitors, nothing to check."
-            exit
-          fi
-
-          new_inhibitors="$(${realpath} "$incoming")/switch-inhibitors"
-          new_inhibitors_sha="$(
-            if [ -f "$new_inhibitors" ]; then
-              ${sha256sum} - < "$new_inhibitors"
+
+            new_inhibitors="$(${realpath} "$incoming")/switch-inhibitors"
+            new_inhibitors_sha="$(
+              if [ -f "$new_inhibitors" ]; then
+                ${sha256sum} - < "$new_inhibitors"
+              else
+                echo 'none'
+              fi
+            )"
+
+            if [ "$new_inhibitors_sha" == "none" ]; then
+              echo
+              echo "The new configuration does not specify switch inhibitors, nothing to check."
+              exit
+            fi
+
+            if [ "$new_inhibitors_sha" != "$booted_inhibitors_sha" ]; then
+              echo
+              echo "Found diff in switch inhibitors:"
+              echo
+              ${diff} --color "$booted_inhibitors" "$new_inhibitors"
+              echo
+              echo "The new configuration contains changes to packages that were"
+              echo "listed as switch inhibitors."
+              echo "You probably want to run 'nixos-rebuild boot' and reboot your system."
+              echo
+              echo "If you really want to switch into this configuration directly, then"
+              echo "you can set NIXOS_NO_CHECK=1 to ignore pre-switch checks."
+              echo
+              echo "WARNING: doing so might cause the switch to fail or your system to become unstable."
+              echo
+              exit 1
             else
-              echo 'none'
+              echo " done"
             fi
-          )"
-
-          if [ "$new_inhibitors_sha" == "none" ]; then
-            echo
-            echo "The new configuration does not specify switch inhibitors, nothing to check."
-            exit
-          fi
-
-          if [ "$new_inhibitors_sha" != "$booted_inhibitors_sha" ]; then
-            echo
-            echo "Found diff in switch inhibitors:"
-            echo
-            ${diff} --color "$booted_inhibitors" "$new_inhibitors"
-            echo
-            echo "The new configuration contains changes to packages that were"
-            echo "listed as switch inhibitors."
-            echo "You probably want to run 'nixos-rebuild boot' and reboot your system."
-            echo
-            echo "If you really want to switch into this configuration directly, then"
-            echo "you can set NIXOS_NO_CHECK=1 to ignore pre-switch checks."
-            echo
-            echo "WARNING: doing so might cause the switch to fail or your system to become unstable."
-            echo
-            exit 1
-          else
-            echo " done"
-          fi
-        '';
+          '';
     };
   };
 }
