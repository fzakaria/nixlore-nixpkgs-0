From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atd: respect system timezone
Date: Thu, 25 Sep 2025 19:17:42 +0000
Message-ID: <446125.patch.f411768c62c1@nixpkgs.nixlore.dev>
In-Reply-To: <446125@nixpkgs.nixlore.dev>
References: <446125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446125/commits/f411768c62c16a9c26fa552d50cc4497c0ecd994
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, the atd service ignored the system timezone and always
used UTC. This caused scheduled jobs to run at the wrong local time.

This commit sets the TZ environment variable from `time.timeZone` and
adds a restart trigger so that atd automatically restarts when the
timezone changes.

Tested manually: after setting `time.timeZone = America/New_York`,
scheduled at jobs run at the expected local times.

Closes: https://github.com/NixOS/nixpkgs/issues/445872
---
 nixos/modules/services/scheduling/atd.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/scheduling/atd.nix b/nixos/modules/services/scheduling/atd.nix
index 31f76dce620f..832186229ac8 100644
--- a/nixos/modules/services/scheduling/atd.nix
+++ b/nixos/modules/services/scheduling/atd.nix
@@ -79,7 +79,6 @@ in
     };
 
     users.groups.atd.gid = config.ids.gids.atd;
-
     systemd.services.atd = {
       description = "Job Execution Daemon (atd)";
       documentation = [ "man:atd(8)" ];
@@ -91,8 +90,6 @@ in
         # Snippets taken and adapted from the original `install' rule of
         # the makefile.
 
-        # We assume these values are those actually used in Nixpkgs for
-        # `at'.
         spooldir=/var/spool/atspool
         jobdir=/var/spool/atjobs
         etcdir=/etc/at
@@ -115,6 +112,14 @@ in
       script = "atd";
 
       serviceConfig.Type = "forking";
+
+      # --- TZ fix for system timezone ---
+      environment = lib.mkIf (config.time.timeZone != null) {
+        TZ = config.time.timeZone;
+      };
+
+      # Restart atd if timezone changes
+      restartTriggers = [ config.time.timeZone ];
     };
   };
 }
