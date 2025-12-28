From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: update /etc/zfs/zed.d symlinks
Date: Sun, 28 Dec 2025 18:35:25 +0000
Message-ID: <474860.patch.e7fcac957619@nixpkgs.nixlore.dev>
In-Reply-To: <474860@nixpkgs.nixlore.dev>
References: <474860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474860/commits/e7fcac957619e23b5f7c6776f3a1b644ad937c45
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.4 renamed some of these, and we were missing a couple in 2.3 as well.
---
 nixos/modules/tasks/filesystems/zfs.nix | 40 +++++++++++++++++--------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 861c8ac8081e..a479b7242f56 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -846,19 +846,33 @@ in
 
       environment.etc =
         lib.genAttrs
-          (map (file: "zfs/zed.d/${file}") [
-            "all-syslog.sh"
-            "pool_import-led.sh"
-            "resilver_finish-start-scrub.sh"
-            "statechange-led.sh"
-            "vdev_attach-led.sh"
-            "zed-functions.sh"
-            "data-notify.sh"
-            "resilver_finish-notify.sh"
-            "scrub_finish-notify.sh"
-            "statechange-notify.sh"
-            "vdev_clear-led.sh"
-          ])
+          (map (file: "zfs/zed.d/${file}") (
+            [
+              "all-syslog.sh"
+              "data-notify.sh"
+              "history_event-zfs-list-cacher.sh"
+              "resilver_finish-notify.sh"
+              "resilver_finish-start-scrub.sh"
+              "scrub_finish-notify.sh"
+              "statechange-notify.sh"
+            ]
+            ++ lib.optionals (lib.versionOlder cfgZfs.package.version "2.4") [
+              "deadman-slot_off.sh"
+              "pool_import-led.sh"
+              "statechange-led.sh"
+              "statechange-slot_off.sh"
+              "vdev_attach-led.sh"
+              "vdev_clear-led.sh"
+            ]
+            ++ lib.optionals (lib.versionAtLeast cfgZfs.package.version "2.4") [
+              "deadman-sync-slot_off.sh"
+              "pool_import-sync-led.sh"
+              "statechange-sync-led.sh"
+              "statechange-sync-slot_off.sh"
+              "vdev_attach-sync-led.sh"
+              "vdev_clear-sync-led.sh"
+            ]
+          ))
           (file: {
             source = "${cfgZfs.package}/etc/${file}";
           })
