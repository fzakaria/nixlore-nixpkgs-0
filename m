From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bacon: 3.25.0 -> 3.26.0
Date: Sat, 26 Sep 2026 13:50:50 +0000
Message-ID: <567166.patch.c95271327e7c@nixpkgs.nixlore.dev>
In-Reply-To: <567166@nixpkgs.nixlore.dev>
References: <567166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567166/commits/c95271327e7c09552e759b2b6cbe58c1f932239f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Canop/bacon/compare/v3.25.0...v3.26.0

Changelog: https://github.com/Canop/bacon/blob/v3.26.0/CHANGELOG.md
---
 pkgs/by-name/ba/bacon/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bacon/package.nix b/pkgs/by-name/ba/bacon/package.nix
index 93919889813b..d22077a200c0 100644
--- a/pkgs/by-name/ba/bacon/package.nix
+++ b/pkgs/by-name/ba/bacon/package.nix
@@ -27,17 +27,17 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bacon";
-  version = "3.25.0";
+  version = "3.26.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Canop";
     repo = "bacon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+7K8hy6zzLUshLc2I24md5FOYq3lB0ivx1VbCRHIXII=";
+    hash = "sha256-PFPHGY8akIZntz/LHUyQph6c+YD4OlppAPd3ols8Htg=";
   };
 
-  cargoHash = "sha256-fAdS77fBUFlSbXu1aw3X3z0ema2FC5fDo8At2GQpGn0=";
+  cargoHash = "sha256-Sl7122Z8irYPVTGUlkwTyrt/f3ZCPlLJG6GP+C7ENGM=";
 
   buildFeatures = lib.optionals withSound [
     "sound"
@@ -52,6 +52,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = lib.optionals withSound soundDependencies;
 
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # no notification on first save
+    "--skip=watch::tests::test_watch_file_saved_by_replacement"
+    "--skip=watch::tests::test_watch_symlinked_file"
+  ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
