From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metadata-cleaner: 2.5.6 -> 4.0.0
Date: Mon, 06 Apr 2026 14:48:10 +0000
Message-ID: <507290.patch.8ec536a05c76@nixpkgs.nixlore.dev>
In-Reply-To: <507290@nixpkgs.nixlore.dev>
References: <507290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507290/commits/8ec536a05c76fbe81c3f253523a2e5e49b2011e8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/metadatacleaner/metadatacleaner/-/compare/v2.5.6...v4.0.0

Changelog: https://gitlab.com/metadatacleaner/metadatacleaner/-/releases/v4.0.0
---
 pkgs/by-name/me/metadata-cleaner/package.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/me/metadata-cleaner/package.nix b/pkgs/by-name/me/metadata-cleaner/package.nix
index 76528cf8336e..ddb41c76614d 100644
--- a/pkgs/by-name/me/metadata-cleaner/package.nix
+++ b/pkgs/by-name/me/metadata-cleaner/package.nix
@@ -12,7 +12,6 @@
   librsvg,
   meson,
   ninja,
-  nix-update-script,
   pkg-config,
   poppler_gi,
   wrapGAppsHook4,
@@ -20,14 +19,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "metadata-cleaner";
-  version = "2.5.6";
+  version = "4.0.0";
   pyproject = false;
 
   src = fetchFromGitLab {
-    owner = "rmnvgr";
-    repo = "metadata-cleaner";
+    owner = "metadatacleaner";
+    repo = "metadatacleaner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J+nwgLbAFoh1gq3J4cqQEShZJCSZesyCjT9DfkCWIHs=";
+    hash = "sha256-9e8uH//FtufYUsvule3JirkeHTjDMebruZ3bAYyDVWY=";
   };
 
   nativeBuildInputs = [
@@ -56,15 +55,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pygobject3
   ];
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
   meta = {
     description = "Python GTK application to view and clean metadata in files, using mat2";
     mainProgram = "metadata-cleaner";
-    homepage = "https://gitlab.com/rmnvgr/metadata-cleaner";
-    changelog = "https://gitlab.com/rmnvgr/metadata-cleaner/-/blob/v${finalAttrs.version}/CHANGELOG.md";
+    homepage = "https://gitlab.com/metadatacleaner/metadatacleaner";
+    changelog = "https://gitlab.com/metadatacleaner/metadatacleaner/-/releases/${finalAttrs.src.tag}";
     license = with lib.licenses; [
       gpl3Plus
       cc-by-sa-40
