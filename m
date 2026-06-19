From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slimserver: 9.1.0 -> 9.1.1
Date: Fri, 19 Jun 2026 12:05:44 +0000
Message-ID: <533274.patch.0e60a13bdc13@nixpkgs.nixlore.dev>
In-Reply-To: <533274@nixpkgs.nixlore.dev>
References: <533274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533274/commits/0e60a13bdc13a02e193bddf3572edb203f1c9896
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://lyrion.org/getting-started/changelog-lms9
(cherry picked from commit 74139cf356de9d1d8bc72f4e440913acf79cc4b3)
---
 pkgs/by-name/sl/slimserver/package.nix | 15 ++++++++++-----
 pkgs/by-name/sl/slimserver/update.nu   | 14 --------------
 2 files changed, 10 insertions(+), 19 deletions(-)
 delete mode 100755 pkgs/by-name/sl/slimserver/update.nu

diff --git a/pkgs/by-name/sl/slimserver/package.nix b/pkgs/by-name/sl/slimserver/package.nix
index c2c2eb4dd3c4..c75292630cd8 100644
--- a/pkgs/by-name/sl/slimserver/package.nix
+++ b/pkgs/by-name/sl/slimserver/package.nix
@@ -6,6 +6,7 @@
   lib,
   makeWrapper,
   monkeys-audio,
+  nix-update-script,
   nixosTests,
   perlPackages,
   sox,
@@ -34,13 +35,13 @@ let
 in
 perlPackages.buildPerlPackage rec {
   pname = "slimserver";
-  version = "9.1.0";
+  version = "9.1.1";
 
   src = fetchFromGitHub {
     owner = "LMS-Community";
     repo = "slimserver";
     tag = version;
-    hash = "sha256-Df7v1oxc1NYiVApU5p1CzB0UxlLqia1RtytgttKdSJo=";
+    hash = "sha256-+GvP4+DdJs7NLB/V2uLq28Pa3K3M9u1Ni86k+PYECOo=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -128,7 +129,12 @@ perlPackages.buildPerlPackage rec {
       inherit (nixosTests) slimserver;
     };
 
-    updateScript = ./update.nu;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "(9\\.[0-9.]+)"
+      ];
+    };
   };
 
   meta = {
@@ -143,7 +149,6 @@ perlPackages.buildPerlPackage rec {
       adamcstephens
       jecaro
     ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/sl/slimserver/update.nu b/pkgs/by-name/sl/slimserver/update.nu
deleted file mode 100755
index 556ed236bb68..000000000000
--- a/pkgs/by-name/sl/slimserver/update.nu
+++ /dev/null
@@ -1,14 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i nu -p nushell common-updater-scripts
-
-# get latest tag, but drop versions 10.0 tags since they are 10+ years old
-let latest_tag = list-git-tags --url=https://github.com/LMS-Community/slimserver | lines | find --invert 10.0 | sort --natural | last
-
-let current_version = nix eval --raw -f default.nix slimserver | str trim
-
-if $latest_tag != $current_version {
-  update-source-version slimserver $latest_tag $"--file=(pwd)/pkgs/by-name/sl/slimserver/package.nix"
-  {before: $current_version, after: $latest_tag}
-} else {
-  "No new version"
-}
