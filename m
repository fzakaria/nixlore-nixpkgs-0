From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt.withConfig: use `runCommand` in place of `runCommandLocal`
Date: Sun, 27 Sep 2026 05:11:13 +0000
Message-ID: <567337.patch.668af8472110@nixpkgs.nixlore.dev>
In-Reply-To: <567337@nixpkgs.nixlore.dev>
References: <567337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567337/commits/668af847211019c2588d9c8f4d9f1034973b6a7a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See related PR: https://github.com/denful/flake-file/pull/138
---
 pkgs/by-name/tr/treefmt/check-wrapper.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/treefmt/check-wrapper.nix b/pkgs/by-name/tr/treefmt/check-wrapper.nix
index 4442f05c45e1..8fa5e260d7c0 100644
--- a/pkgs/by-name/tr/treefmt/check-wrapper.nix
+++ b/pkgs/by-name/tr/treefmt/check-wrapper.nix
@@ -1,7 +1,7 @@
 {
   lib,
   gitMinimal,
-  runCommandLocal,
+  runCommand,
   gitSetupHook,
   stdenvNoCC,
   wrapper,
@@ -12,9 +12,10 @@
   Input argument is the path to the project tree.
 */
 project:
-runCommandLocal "${lib.getName wrapper}-check"
+runCommand "${lib.getName wrapper}-check"
   {
     __structuredAttrs = true;
+    preferLocalBuild = true;
     strictDeps = true;
     nativeBuildInputs = [
       gitMinimal
