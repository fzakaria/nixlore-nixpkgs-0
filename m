From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dendrite: remove from matrix maintainer team
Date: Sat, 16 May 2026 13:02:52 +0000
Message-ID: <520907.patch.65dc9dd1f5b1@nixpkgs.nixlore.dev>
In-Reply-To: <520907@nixpkgs.nixlore.dev>
References: <520907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520907/commits/65dc9dd1f5b18373ab2d709ab0c35417de4eef69
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes zero sense to have it in this team. Dendrite is something
that's (hopefully) rarely deployed and noone from this team touched this
package since 2024-11.
---
 nixos/tests/matrix/dendrite.nix      | 3 ---
 pkgs/by-name/de/dendrite/package.nix | 1 -
 2 files changed, 4 deletions(-)

diff --git a/nixos/tests/matrix/dendrite.nix b/nixos/tests/matrix/dendrite.nix
index 0540cb3b7f3c..0d5129e553d5 100644
--- a/nixos/tests/matrix/dendrite.nix
+++ b/nixos/tests/matrix/dendrite.nix
@@ -8,9 +8,6 @@ let
 in
 {
   name = "dendrite";
-  meta = {
-    maintainers = pkgs.lib.teams.matrix.members;
-  };
 
   nodes = {
     homeserver =
diff --git a/pkgs/by-name/de/dendrite/package.nix b/pkgs/by-name/de/dendrite/package.nix
index a47f9f733118..227a78356917 100644
--- a/pkgs/by-name/de/dendrite/package.nix
+++ b/pkgs/by-name/de/dendrite/package.nix
@@ -70,7 +70,6 @@ buildGoModule (finalAttrs: {
     description = "Second-generation Matrix homeserver written in Go";
     changelog = "https://github.com/element-hq/dendrite/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Plus;
-    teams = [ lib.teams.matrix ];
     platforms = lib.platforms.unix;
   };
 })
