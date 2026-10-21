From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] maintainers: rename danklinux team to duxlabs
Date: Wed, 21 Oct 2026 14:49:10 +0000
Message-ID: <576876.patch.df3b03947458@nixpkgs.nixlore.dev>
In-Reply-To: <576876@nixpkgs.nixlore.dev>
References: <576876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576876/commits/df3b03947458de1f8eaa89c040a84f6464822f32
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename the team and update all package and module references.
---
 maintainers/team-list.nix                      | 18 +++++++++---------
 nixos/modules/programs/dsearch.nix             |  2 +-
 nixos/modules/programs/wayland/dms-shell.nix   |  2 +-
 .../services/display-managers/dms-greeter.nix  |  2 +-
 pkgs/by-name/da/dankcalendar/package.nix       |  2 +-
 pkgs/by-name/dg/dgop/package.nix               |  2 +-
 pkgs/by-name/dm/dms-greeter/package.nix        |  2 +-
 pkgs/by-name/dm/dms-shell/package.nix          |  2 +-
 pkgs/by-name/ds/dsearch/package.nix            |  2 +-
 9 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index ead4aae501f7..40736b795582 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -183,15 +183,6 @@ with lib.maintainers;
     github = "cuda-maintainers";
   };
 
-  danklinux = {
-    members = [
-      luckshiba
-      marcusramberg
-    ];
-    scope = "Maintain DankMaterialShell and related packages and modules from Dank Linux.";
-    shortName = "Dank Linux";
-  };
-
   darwin = {
     github = "darwin-core";
     enableFeatureFreezePing = true;
@@ -233,6 +224,15 @@ with lib.maintainers;
     shortName = "dotnet";
   };
 
+  duxlabs = {
+    members = [
+      luckshiba
+      marcusramberg
+    ];
+    scope = "Maintain Dux Shell and related packages and modules from Dux Labs.";
+    shortName = "Dux Labs";
+  };
+
   electron = {
     members = [
       tomasajt
diff --git a/nixos/modules/programs/dsearch.nix b/nixos/modules/programs/dsearch.nix
index 5e99478054d3..f6e90a088c8c 100644
--- a/nixos/modules/programs/dsearch.nix
+++ b/nixos/modules/programs/dsearch.nix
@@ -49,5 +49,5 @@ in
     systemd.user.services.dsearch.wantedBy = mkIf cfg.systemd.enable [ cfg.systemd.target ];
   };
 
-  meta.teams = [ lib.teams.danklinux ];
+  meta.teams = [ lib.teams.duxlabs ];
 }
diff --git a/nixos/modules/programs/wayland/dms-shell.nix b/nixos/modules/programs/wayland/dms-shell.nix
index ab65d81c1020..0db8a0f7896c 100644
--- a/nixos/modules/programs/wayland/dms-shell.nix
+++ b/nixos/modules/programs/wayland/dms-shell.nix
@@ -168,5 +168,5 @@ in
     hardware.graphics.enable = lib.mkDefault true;
   };
 
-  meta.teams = [ lib.teams.danklinux ];
+  meta.teams = [ lib.teams.duxlabs ];
 }
diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
index 53996b3f064f..dbf27f14a112 100644
--- a/nixos/modules/services/display-managers/dms-greeter.nix
+++ b/nixos/modules/services/display-managers/dms-greeter.nix
@@ -371,5 +371,5 @@ in
     services.libinput.enable = mkDefault true;
   };
 
-  meta.teams = [ lib.teams.danklinux ];
+  meta.teams = [ lib.teams.duxlabs ];
 }
diff --git a/pkgs/by-name/da/dankcalendar/package.nix b/pkgs/by-name/da/dankcalendar/package.nix
index 7b8a8562787e..fb56d4b51461 100644
--- a/pkgs/by-name/da/dankcalendar/package.nix
+++ b/pkgs/by-name/da/dankcalendar/package.nix
@@ -71,7 +71,7 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/AvengeMedia/dankcalendar/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.th1nkk1d ];
-    teams = [ lib.teams.danklinux ];
+    teams = [ lib.teams.duxlabs ];
     mainProgram = "dcal";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/dg/dgop/package.nix b/pkgs/by-name/dg/dgop/package.nix
index 7a9c6e5f5fd0..3686f2ce579a 100644
--- a/pkgs/by-name/dg/dgop/package.nix
+++ b/pkgs/by-name/dg/dgop/package.nix
@@ -43,7 +43,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/AvengeMedia/dgop";
     changelog = "https://github.com/AvengeMedia/dgop/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    teams = [ lib.teams.danklinux ];
+    teams = [ lib.teams.duxlabs ];
     mainProgram = "dgop";
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/dm/dms-greeter/package.nix b/pkgs/by-name/dm/dms-greeter/package.nix
index 3e51e2a995a4..0476165616f1 100644
--- a/pkgs/by-name/dm/dms-greeter/package.nix
+++ b/pkgs/by-name/dm/dms-greeter/package.nix
@@ -57,7 +57,7 @@ buildGoModule (finalAttrs: {
     platforms = lib.platforms.linux;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ johnrtitor ];
-    teams = [ lib.teams.danklinux ];
+    teams = [ lib.teams.duxlabs ];
     mainProgram = "dms-greeter";
   };
 })
diff --git a/pkgs/by-name/dm/dms-shell/package.nix b/pkgs/by-name/dm/dms-shell/package.nix
index 91e268881f79..a9ea4ce12a0c 100644
--- a/pkgs/by-name/dm/dms-shell/package.nix
+++ b/pkgs/by-name/dm/dms-shell/package.nix
@@ -115,7 +115,7 @@ buildGoModule (
       homepage = "https://danklinux.com";
       changelog = "https://github.com/AvengeMedia/DankMaterialShell/releases/tag/v${finalAttrs.version}";
       license = lib.licenses.mit;
-      teams = [ lib.teams.danklinux ];
+      teams = [ lib.teams.duxlabs ];
       mainProgram = "dms";
       platforms = lib.platforms.linux;
     };
diff --git a/pkgs/by-name/ds/dsearch/package.nix b/pkgs/by-name/ds/dsearch/package.nix
index 163218b0512b..7342d48e79d5 100644
--- a/pkgs/by-name/ds/dsearch/package.nix
+++ b/pkgs/by-name/ds/dsearch/package.nix
@@ -47,7 +47,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/AvengeMedia/danksearch";
     changelog = "https://github.com/AvengeMedia/danksearch/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    teams = [ lib.teams.danklinux ];
+    teams = [ lib.teams.duxlabs ];
     mainProgram = "dsearch";
     platforms = lib.platforms.unix;
   };
