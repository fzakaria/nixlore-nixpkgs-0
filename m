From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] switch-to-configuration-ng: pull common code out of the different conditional branches
Date: Fri, 19 Jun 2026 13:28:10 +0000
Message-ID: <533299.patch.cac02061f84a@nixpkgs.nixlore.dev>
In-Reply-To: <533299@nixpkgs.nixlore.dev>
References: <533299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533299/commits/cac02061f84ad05a4d8db7c6f245fbe21b70f4c2
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All branches here are restarting instead of reloading, so it makes sense
to remove the unit from units_to_reload in all cases.
---
 .../sw/switch-to-configuration-ng/src/main.rs | 23 ++++---------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index b5d307d7bdb1..55d1d93bde34 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -743,11 +743,6 @@ fn handle_modified_unit(
                 // This unit should be restarted instead of stopped and started.
                 units_to_restart.insert(unit.to_string(), ());
                 record_unit(&restart_list, unit);
-                // Remove from units to reload so we don't restart and reload
-                if units_to_reload.contains_key(unit) {
-                    units_to_reload.remove(unit);
-                    unrecord_unit(&reload_list, unit);
-                }
             } else {
                 // If this unit is socket-activated, then stop the socket unit(s) as well, and
                 // restart the socket(s) instead of the service.
@@ -804,14 +799,6 @@ fn handle_modified_unit(
                         } else if socket_in_new_config {
                             // Transitioning to socket activation; let the socket start it.
                             socket_activated = true;
-                        } else {
-                            continue;
-                        }
-
-                        // Remove from units to reload so we don't restart and reload
-                        if units_to_reload.contains_key(unit) {
-                            units_to_reload.remove(unit);
-                            unrecord_unit(&reload_list, unit);
                         }
                     }
                 }
@@ -840,11 +827,11 @@ fn handle_modified_unit(
                 } else {
                     units_to_stop.insert(unit.to_string(), ());
                 }
-                // Remove from units to reload so we don't restart and reload
-                if units_to_reload.contains_key(unit) {
-                    units_to_reload.remove(unit);
-                    unrecord_unit(&reload_list, unit);
-                }
+            }
+
+            // Remove from units to reload so we don't restart and reload
+            if units_to_reload.remove(unit).is_some() {
+                unrecord_unit(&reload_list, unit);
             }
         }
     }
