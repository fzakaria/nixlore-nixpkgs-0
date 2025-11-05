From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "ci/treefmt: disable biome for now"
Date: Wed, 05 Nov 2025 18:55:46 +0000
Message-ID: <458899.patch.bd68d14c1681@nixpkgs.nixlore.dev>
In-Reply-To: <458899@nixpkgs.nixlore.dev>
References: <458899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458899/commits/bd68d14c16814d999ac6335ed75c5dc92dea2fd1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 66260cc8c48f38529c559ce9529d9398bc8d4837.

(cherry picked from commit 7f7f879f921405c2fe48abaefbc98a7c318ddead)
---
 ci/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/ci/default.nix b/ci/default.nix
index 3aa463095cde..972c679a1492 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -48,8 +48,7 @@ let
         programs.actionlint.enable = true;
 
         programs.biome = {
-          # FIXME: Disabled temporarily due to https://github.com/numtide/treefmt-nix/pull/430
-          enable = false;
+          enable = true;
           settings.formatter = {
             useEditorconfig = true;
           };
@@ -59,10 +58,10 @@ let
           };
           settings.json.formatter.enabled = false;
         };
-        # settings.formatter.biome.excludes = [
-        #   "*.min.js"
-        #   "pkgs/*"
-        # ];
+        settings.formatter.biome.excludes = [
+          "*.min.js"
+          "pkgs/*"
+        ];
 
         programs.keep-sorted.enable = true;
 
