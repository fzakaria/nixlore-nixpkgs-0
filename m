From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pgbadger: use regular callPackage
Date: Sun, 01 Nov 2026 20:08:00 +0000
Message-ID: <581905.patch.858ea973bf60@nixpkgs.nixlore.dev>
In-Reply-To: <581905@nixpkgs.nixlore.dev>
References: <581905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581905/commits/858ea973bf601b6a52bc2ee7ee367f508e533196
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pgbadger/default.nix | 11 ++++-------
 pkgs/top-level/all-packages.nix      |  2 +-
 2 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/pgbadger/default.nix b/pkgs/tools/misc/pgbadger/default.nix
index 17de3ebf1f7a..ebb9b9ed1f4a 100644
--- a/pkgs/tools/misc/pgbadger/default.nix
+++ b/pkgs/tools/misc/pgbadger/default.nix
@@ -1,18 +1,15 @@
 {
-  buildPerlPackage,
+  lib,
   bzip2,
   fetchFromGitHub,
-  JSONXS,
-  lib,
+  perlPackages,
   nix-update-script,
   pgbadger,
-  PodMarkdown,
   testers,
-  TextCSV_XS,
   which,
 }:
 
-buildPerlPackage rec {
+perlPackages.buildPerlPackage rec {
   pname = "pgbadger";
   version = "13.2";
 
@@ -31,7 +28,7 @@ buildPerlPackage rec {
 
   env.PERL_MM_OPT = "INSTALL_BASE=${placeholder "out"}";
 
-  buildInputs = [
+  buildInputs = with perlPackages; [
     JSONXS
     PodMarkdown
     TextCSV_XS
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 100be78b1c59..df1c057e89cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2447,7 +2447,7 @@ with pkgs;
 
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
-  pgbadger = perlPackages.callPackage ../tools/misc/pgbadger { };
+  pgbadger = callPackage ../tools/misc/pgbadger { };
 
   # ntfsprogs are merged into ntfs-3g
   ntfsprogs = pkgs.ntfs3g;
