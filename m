From: "Colorman" <foss@colorman.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argononed: dont use absolute path when looking up power commands
Date: Sun, 18 Jan 2026 00:40:16 +0000
Message-ID: <481187.patch.bc7428c30a04@nixpkgs.nixlore.dev>
In-Reply-To: <481187@nixpkgs.nixlore.dev>
References: <481187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481187/commits/bc7428c30a04292084a7885063f97733c7875802
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ar/argononed/fix-hardcoded-reboot-poweroff-paths.patch    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/argononed/fix-hardcoded-reboot-poweroff-paths.patch b/pkgs/by-name/ar/argononed/fix-hardcoded-reboot-poweroff-paths.patch
index f7098f72c54f..7e85b1cbbb7d 100644
--- a/pkgs/by-name/ar/argononed/fix-hardcoded-reboot-poweroff-paths.patch
+++ b/pkgs/by-name/ar/argononed/fix-hardcoded-reboot-poweroff-paths.patch
@@ -5,14 +5,14 @@
              log_message(LOG_DEBUG, "EXEC REBOOT");
              sync();
 -            system("/sbin/reboot");
-+            system("/run/current-system/sw/bin/reboot");
++            system("reboot");
          }
          if (count >= 39 && count <= 41)
          {
              log_message(LOG_DEBUG, "EXEC SHUTDOWN");
              sync();
 -            system("/sbin/poweroff");
-+            system("/run/current-system/sw/bin/poweroff");
++            system("poweroff");
          }
      } else {
          log_message(LOG_INFO + LOG_BOLD,"Daemon Ready");
