From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] lib.teams: Remove dummy Nixpkgs committers team and hardcode into feature freeze script
Date: Sat, 11 Oct 2025 01:15:07 +0000
Message-ID: <450864.patch.7ff3f688eef4@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864/commits/7ff3f688eef44651c0dc3cd9a30e73b79699a641
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no reason this needs to be exposed under `lib.teams`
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
index 05618888e41f..e1399498a862 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -418,15 +418,6 @@ with lib.maintainers;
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
