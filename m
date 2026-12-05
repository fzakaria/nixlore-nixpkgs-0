From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rocsolver: cleanup old build timeout
Date: Sat, 05 Dec 2026 11:11:45 +0000
Message-ID: <597892.patch.5619cf394b6d@nixpkgs.nixlore.dev>
In-Reply-To: <597892@nixpkgs.nixlore.dev>
References: <597892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597892/commits/5619cf394b6d6623e94f94a70451738cd8a7326f
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rocsolver now builds in ~25 minutes on hydra.
Add /10 /7 version of the diff to resolve conflict
---
 pkgs/development/rocm-modules/10/rocsolver/default.nix | 2 --
 pkgs/development/rocm-modules/7/rocsolver/default.nix  | 2 --
 2 files changed, 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/rocsolver/default.nix b/pkgs/development/rocm-modules/10/rocsolver/default.nix
index a70d06e30efc..e22a46a1f6e9 100644
--- a/pkgs/development/rocm-modules/10/rocsolver/default.nix
+++ b/pkgs/development/rocm-modules/10/rocsolver/default.nix
@@ -129,7 +129,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd2;
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
-    timeout = 14400; # 4 hours
-    maxSilent = 14400; # 4 hours
   };
 })
diff --git a/pkgs/development/rocm-modules/7/rocsolver/default.nix b/pkgs/development/rocm-modules/7/rocsolver/default.nix
index a70d06e30efc..e22a46a1f6e9 100644
--- a/pkgs/development/rocm-modules/7/rocsolver/default.nix
+++ b/pkgs/development/rocm-modules/7/rocsolver/default.nix
@@ -129,7 +129,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd2;
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
-    timeout = 14400; # 4 hours
-    maxSilent = 14400; # 4 hours
   };
 })
