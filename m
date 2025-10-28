From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] lib.teams: Remove dummy Nixpkgs committers team and hardcode into feature freeze script
Date: Tue, 28 Oct 2025 10:35:07 +0000
Message-ID: <456422.patch.cfacfa09f121@nixpkgs.nixlore.dev>
In-Reply-To: <456422@nixpkgs.nixlore.dev>
References: <456422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456422/commits/cfacfa09f1210059c968956dfd4c82d7abb9c5dd
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no reason this needs to be exposed under `lib.teams`

(cherry picked from commit 7ff3f688eef44651c0dc3cd9a30e73b79699a641)
---
 maintainers/scripts/feature-freeze-teams.pl | 2 ++
 maintainers/team-list.nix                   | 9 ---------
 2 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/maintainers/scripts/feature-freeze-teams.pl b/maintainers/scripts/feature-freeze-teams.pl
index 2854eca5655b..4b1dd409b794 100755
--- a/maintainers/scripts/feature-freeze-teams.pl
+++ b/maintainers/scripts/feature-freeze-teams.pl
@@ -75,3 +75,5 @@ while (my ($team_nix_key, $team_config) = each %{$data}) {
 
     print {*STDOUT} "\n";
 }
+
+print {*STDOUT} "Everyone else: \@NixOS/nixpkgs-committers\n";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index fcc1646c554a..e17dd5386d99 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -389,15 +389,6 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
-  # Dummy group for the "everyone else" section
-  feature-freeze-everyone-else = {
-    members = [ ];
-    github = "nixpkgs-committers";
-    scope = "Dummy team for the #everyone else' section during feture freezes, not to be used as package maintainers!";
-    shortName = "Everyone else";
-    enableFeatureFreezePing = true;
-  };
-
   flutter = {
     members = [
       mkg20001
