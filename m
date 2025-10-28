From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] lib.teams: Add githubMaintainers field
Date: Tue, 28 Oct 2025 10:35:13 +0000
Message-ID: <456422.patch.2e0cd80b3531@nixpkgs.nixlore.dev>
In-Reply-To: <456422@nixpkgs.nixlore.dev>
References: <456422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456422/commits/2e0cd80b3531a8098f009f8d9f94a6c8b72f1cb7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is so you can figure out who to ask to get added to the team

Also avoid an unecessary `{ inherit lib; }` argument

(cherry picked from commit ddf8b5da4a6d7fc8b30387e5a5626b0309967cca)
---
 lib/tests/teams.nix                | 6 +++++-
 maintainers/computed-team-list.nix | 1 +
 maintainers/team-list.nix          | 4 ++++
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/lib/tests/teams.nix b/lib/tests/teams.nix
index ffe746a781ca..726e7f63a8e9 100644
--- a/lib/tests/teams.nix
+++ b/lib/tests/teams.nix
@@ -24,13 +24,17 @@ let
           default = false;
         };
         members = lib.mkOption {
-          type = types.listOf (types.submodule (import ./maintainer-module.nix { inherit lib; }));
+          type = types.listOf (types.submodule ./maintainer-module.nix);
           default = [ ];
         };
         github = lib.mkOption {
           type = types.str;
           default = "";
         };
+        githubMaintainers = lib.mkOption {
+          type = types.listOf (types.submodule ./maintainer-module.nix);
+          default = [ ];
+        };
       };
     };
 
diff --git a/maintainers/computed-team-list.nix b/maintainers/computed-team-list.nix
index f9413d76e453..bcb8a0f9c237 100644
--- a/maintainers/computed-team-list.nix
+++ b/maintainers/computed-team-list.nix
@@ -43,6 +43,7 @@ lib.mapAttrs (
       members =
         maintainerSetToList attrs.github githubTeam.maintainers
         ++ maintainerSetToList attrs.github githubTeam.members;
+      githubMaintainers = maintainerSetToList attrs.github githubTeam.maintainers;
     }
   else
     attrs
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d8611bd95258..9e6ead158edd 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -18,6 +18,10 @@
       or larger ecosystems within nixpkgs.
   - `github` will ping the specified GitHub team and sync the `members`, `scope` and `shortName` fields from it
 
+  If `github` is specified and you'd like to be added to the team, contact one of the `githubMaintainers` of the team:
+
+      nix eval -f lib teams.someTeam.githubMaintainers --json | jq
+
   More fields may be added in the future.
 
   When editing this file:
