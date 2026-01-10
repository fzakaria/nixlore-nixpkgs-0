From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/serokell: drop
Date: Sat, 10 Jan 2026 23:10:11 +0000
Message-ID: <478855.patch.ee3d4da1063f@nixpkgs.nixlore.dev>
In-Reply-To: <478855@nixpkgs.nixlore.dev>
References: <478855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478855/commits/ee3d4da1063faaa589115bf22fb8e714bf04a7ae
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                 | 7 -------
 nixos/tests/oci-containers.nix            | 2 +-
 pkgs/by-name/ac/acme-sh/package.nix       | 1 -
 pkgs/by-name/da/danger-gitlab/package.nix | 1 -
 pkgs/by-name/de/deploy-rs/package.nix     | 1 -
 pkgs/by-name/oa/oauth2-proxy/package.nix  | 1 -
 pkgs/by-name/va/vault-bin/package.nix     | 1 -
 pkgs/by-name/yo/youtrack/package.nix      | 1 -
 8 files changed, 1 insertion(+), 14 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7b95a1030df9..9c0fe35e1aa7 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -901,13 +901,6 @@ with lib.maintainers;
     shortName = "secshell";
   };
 
-  serokell = {
-    # Verify additions by approval of an already existing member of the team.
-    members = [ balsoft ];
-    scope = "Group registration for Serokell employees who collectively maintain packages.";
-    shortName = "Serokell employees";
-  };
-
   stdenv = {
     enableFeatureFreezePing = true;
     github = "stdenv";
diff --git a/nixos/tests/oci-containers.nix b/nixos/tests/oci-containers.nix
index 9d41e4baffdf..947af777bc73 100644
--- a/nixos/tests/oci-containers.nix
+++ b/nixos/tests/oci-containers.nix
@@ -16,7 +16,7 @@ let
     makeTest {
       name = "oci-containers-${backend}";
 
-      meta.maintainers = lib.teams.serokell.members ++ (with lib.maintainers; [ benley ]);
+      meta.maintainers = with lib.maintainers; [ benley ];
 
       nodes = {
         ${backend} =
diff --git a/pkgs/by-name/ac/acme-sh/package.nix b/pkgs/by-name/ac/acme-sh/package.nix
index 27c3f9d6278a..90d9d9d4b744 100644
--- a/pkgs/by-name/ac/acme-sh/package.nix
+++ b/pkgs/by-name/ac/acme-sh/package.nix
@@ -74,7 +74,6 @@ stdenv.mkDerivation rec {
       - Cron job notifications for renewal or error etc.
     '';
     license = lib.licenses.gpl3Only;
-    teams = [ lib.teams.serokell ];
     inherit (coreutils.meta) platforms;
     mainProgram = "acme.sh";
   };
diff --git a/pkgs/by-name/da/danger-gitlab/package.nix b/pkgs/by-name/da/danger-gitlab/package.nix
index 1079c0524e7a..5e7744cf622e 100644
--- a/pkgs/by-name/da/danger-gitlab/package.nix
+++ b/pkgs/by-name/da/danger-gitlab/package.nix
@@ -15,7 +15,6 @@ bundlerApp {
     description = "Gem that exists to ensure all dependencies are set up for Danger with GitLab";
     homepage = "https://github.com/danger/danger-gitlab-gem";
     license = lib.licenses.mit;
-    teams = with lib.teams; [ serokell ];
     mainProgram = "danger";
   };
 }
diff --git a/pkgs/by-name/de/deploy-rs/package.nix b/pkgs/by-name/de/deploy-rs/package.nix
index f5e6522fdbe4..8fdae840ab5d 100644
--- a/pkgs/by-name/de/deploy-rs/package.nix
+++ b/pkgs/by-name/de/deploy-rs/package.nix
@@ -25,7 +25,6 @@ rustPlatform.buildRustPackage {
       teutat3s
       jk
     ];
-    teams = [ lib.teams.serokell ];
     mainProgram = "deploy";
   };
 }
diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
index 191de4d0a340..adeaa6007fb3 100644
--- a/pkgs/by-name/oa/oauth2-proxy/package.nix
+++ b/pkgs/by-name/oa/oauth2-proxy/package.nix
@@ -28,7 +28,6 @@ buildGoModule rec {
     description = "Reverse proxy that provides authentication with Google, Github, or other providers";
     homepage = "https://github.com/oauth2-proxy/oauth2-proxy/";
     license = lib.licenses.mit;
-    teams = [ lib.teams.serokell ];
     mainProgram = "oauth2-proxy";
   };
 }
diff --git a/pkgs/by-name/va/vault-bin/package.nix b/pkgs/by-name/va/vault-bin/package.nix
index f896a12e7074..a7c0cc80a2e7 100644
--- a/pkgs/by-name/va/vault-bin/package.nix
+++ b/pkgs/by-name/va/vault-bin/package.nix
@@ -67,7 +67,6 @@ stdenv.mkDerivation rec {
       Chili-Man
       techknowlogick
     ];
-    teams = [ lib.teams.serokell ];
     mainProgram = "vault";
     platforms = [
       "x86_64-linux"
diff --git a/pkgs/by-name/yo/youtrack/package.nix b/pkgs/by-name/yo/youtrack/package.nix
index 2b7a94b95cea..3407bb4f4c92 100644
--- a/pkgs/by-name/yo/youtrack/package.nix
+++ b/pkgs/by-name/yo/youtrack/package.nix
@@ -44,7 +44,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Issue tracking and project management tool for developers";
     maintainers = [ lib.maintainers.leona ];
-    teams = [ lib.teams.serokell ];
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     # https://www.jetbrains.com/youtrack/buy/license.html
     license = lib.licenses.unfree;
