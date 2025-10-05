From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tests.stdenv: remove `__attrsFailEvaluation`
Date: Sun, 05 Oct 2025 15:44:22 +0000
Message-ID: <448890.patch.0b72d8e29712@nixpkgs.nixlore.dev>
In-Reply-To: <448890@nixpkgs.nixlore.dev>
References: <448890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448890/commits/0b72d8e2971265c1b5dd4deee4bdecb2d0813ff0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These attrs do not fail to Eval on Darwin anymore

(cherry picked from commit b494b7ed40435689165c70be2d24d7b10ab0ff24)
---
 pkgs/test/stdenv/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
index 88b75838df3c..eed529f9fc2a 100644
--- a/pkgs/test/stdenv/default.nix
+++ b/pkgs/test/stdenv/default.nix
@@ -218,9 +218,6 @@ let
 in
 
 {
-  # Disable on Darwin due to assumptions with __bootPackages
-  __attrsFailEvaluation = stdenv.hostPlatform.isDarwin;
-
   # tests for hooks in `stdenv.defaultNativeBuildInputs`
   hooks = lib.recurseIntoAttrs (
     import ./hooks.nix {
