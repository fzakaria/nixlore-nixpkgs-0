From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treefmt.withConfig: use `gitSetupHook`
Date: Sun, 27 Sep 2026 14:10:02 +0000
Message-ID: <567512.patch.d81c381e3ece@nixpkgs.nixlore.dev>
In-Reply-To: <567512@nixpkgs.nixlore.dev>
References: <567512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567512/commits/d81c381e3ecebc2ce3777208ab2fafc784662e71
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treefmt/check-wrapper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/treefmt/check-wrapper.nix b/pkgs/by-name/tr/treefmt/check-wrapper.nix
index 151a99904714..4442f05c45e1 100644
--- a/pkgs/by-name/tr/treefmt/check-wrapper.nix
+++ b/pkgs/by-name/tr/treefmt/check-wrapper.nix
@@ -2,6 +2,7 @@
   lib,
   gitMinimal,
   runCommandLocal,
+  gitSetupHook,
   stdenvNoCC,
   wrapper,
 }:
@@ -17,6 +18,7 @@ runCommandLocal "${lib.getName wrapper}-check"
     strictDeps = true;
     nativeBuildInputs = [
       gitMinimal
+      gitSetupHook
       wrapper
     ];
     inherit project;
@@ -34,8 +36,6 @@ runCommandLocal "${lib.getName wrapper}-check"
 
     # Setup a git repo
     git init --initial-branch main
-    git config user.name nixbld
-    git config user.email nixbld@example.com
     git add .
     git commit -m init --quiet
 
