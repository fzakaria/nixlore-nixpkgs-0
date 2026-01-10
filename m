From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/bitnomial: drop
Date: Sat, 10 Jan 2026 18:56:58 +0000
Message-ID: <478784.patch.2de31ed877da@nixpkgs.nixlore.dev>
In-Reply-To: <478784@nixpkgs.nixlore.dev>
References: <478784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478784/commits/2de31ed877dad4d773dc95c4d225664cd28a2a87
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                       | 10 ----------
 pkgs/by-name/ap/aptly/package.nix               |  7 +++++--
 pkgs/by-name/gr/grafana-dash-n-grab/package.nix |  5 ++++-
 pkgs/by-name/tf/tftui/package.nix               |  5 ++++-
 4 files changed, 13 insertions(+), 14 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7b95a1030df9..9f65d66163e6 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -96,16 +96,6 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
-  bitnomial = {
-    # Verify additions to this team with at least one already existing member of the team.
-    members = [
-      cdepillabout
-      wraithm
-    ];
-    scope = "Group registration for packages maintained by Bitnomial.";
-    shortName = "Bitnomial employees";
-  };
-
   blockchains = {
     members = [
       mmahut
diff --git a/pkgs/by-name/ap/aptly/package.nix b/pkgs/by-name/ap/aptly/package.nix
index 0d355bd8d83b..3028101b0b06 100644
--- a/pkgs/by-name/ap/aptly/package.nix
+++ b/pkgs/by-name/ap/aptly/package.nix
@@ -65,8 +65,11 @@ buildGoModule (finalAttrs: {
     description = "Debian repository management tool";
     license = lib.licenses.mit;
     changelog = "https://github.com/aptly-dev/aptly/releases/tag/v${finalAttrs.version}";
-    maintainers = [ lib.maintainers.montag451 ];
-    teams = [ lib.teams.bitnomial ];
+    maintainers = with lib.maintainers; [
+      cdepillabout
+      montag451
+      wraithm
+    ];
     mainProgram = "aptly";
   };
 })
diff --git a/pkgs/by-name/gr/grafana-dash-n-grab/package.nix b/pkgs/by-name/gr/grafana-dash-n-grab/package.nix
index 62b268b52d69..6b79a75e607c 100644
--- a/pkgs/by-name/gr/grafana-dash-n-grab/package.nix
+++ b/pkgs/by-name/gr/grafana-dash-n-grab/package.nix
@@ -32,7 +32,10 @@ buildGoModule rec {
     description = "Grafana Dash-n-Grab (gdg) -- backup and restore Grafana dashboards, datasources, and other entities";
     license = lib.licenses.bsd3;
     homepage = "https://github.com/esnet/gdg";
-    teams = [ lib.teams.bitnomial ];
+    maintainers = with lib.maintainers; [
+      cdepillabout
+      wraithm
+    ];
     mainProgram = "gdg";
     changelog = "https://github.com/esnet/gdg/releases/tag/v${version}";
   };
diff --git a/pkgs/by-name/tf/tftui/package.nix b/pkgs/by-name/tf/tftui/package.nix
index 9090c0961b45..aeee88fd0210 100644
--- a/pkgs/by-name/tf/tftui/package.nix
+++ b/pkgs/by-name/tf/tftui/package.nix
@@ -51,7 +51,10 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/idoavrah/terraform-tui";
     changelog = "https://github.com/idoavrah/terraform-tui/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    teams = [ lib.teams.bitnomial ];
+    maintainers = with lib.maintainers; [
+      cdepillabout
+      wraithm
+    ];
     mainProgram = "tftui";
   };
 }
