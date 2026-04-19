From: "Nadja Yang" <nadja@njy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] leanPackages.mathlib: add comment for leangz-raw
Date: Sun, 19 Apr 2026 19:23:13 +0000
Message-ID: <511524.patch.d63d353258b2@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524/commits/d63d353258b2124b3757ae770e08c8eae14bebfc
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mauricio Collares <mauricio@collares.org>
---
 pkgs/development/lean-modules/mathlib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/lean-modules/mathlib/default.nix b/pkgs/development/lean-modules/mathlib/default.nix
index 36e3222f0033..8b76f66964c4 100644
--- a/pkgs/development/lean-modules/mathlib/default.nix
+++ b/pkgs/development/lean-modules/mathlib/default.nix
@@ -15,6 +15,7 @@
 }:
 
 let
+  # build leangz without zstd support, to improve Hydra's xz compression ratio
   leangz-raw = leangz.overrideAttrs { cargoBuildNoDefaultFeatures = true; };
 
   mathlib__archive = buildLakePackage (finalAttrs: {
