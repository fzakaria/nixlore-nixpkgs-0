From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/forgejo,forgejo{,-lts,-runner}: Adopt by Forgejo team
Date: Mon, 15 Dec 2025 19:14:31 +0000
Message-ID: <471108.patch.9700f8df35e1@nixpkgs.nixlore.dev>
In-Reply-To: <471108@nixpkgs.nixlore.dev>
References: <471108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471108/commits/9700f8df35e13501361485886ab369eb3228c65c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 271afff1c2bda34822c881b6bbb85c29e0661762)
---
 nixos/modules/services/misc/forgejo.nix    |  6 +-----
 pkgs/by-name/fo/forgejo-runner/package.nix |  9 ++-------
 pkgs/by-name/fo/forgejo/generic.nix        | 10 +---------
 3 files changed, 4 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index ceee3e080eb5..a005ef47faa2 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -849,9 +849,5 @@ in
   };
 
   meta.doc = ./forgejo.md;
-  meta.maintainers = with lib.maintainers; [
-    bendlas
-    emilylange
-    pyrox0
-  ];
+  meta.maintainers = lib.teams.forgejo.members;
 }
diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index c446d6245027..ca4b73b1cc57 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -100,13 +100,8 @@ buildGoModule rec {
     homepage = "https://code.forgejo.org/forgejo/runner";
     changelog = "https://code.forgejo.org/forgejo/runner/releases/tag/${src.rev}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      adamcstephens
-      emilylange
-      christoph-heiss
-      tebriel
-      nrabulinski
-    ];
+    maintainers = with lib.maintainers; [ nrabulinski ];
+    teams = [ lib.teams.forgejo ];
     mainProgram = "forgejo-runner";
   };
 }
diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index 1db5124e8fd5..a2978255d517 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -192,15 +192,7 @@ buildGoModule rec {
     homepage = "https://forgejo.org";
     changelog = "https://codeberg.org/forgejo/forgejo/releases/tag/v${version}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      emilylange
-      urandom
-      bendlas
-      adamcstephens
-      marie
-      pyrox0
-      tebriel
-    ];
+    teams = [ lib.teams.forgejo ];
     broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "forgejo";
   };
